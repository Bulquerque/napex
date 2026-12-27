import { spawn, spawnSync } from "node:child_process";
import { createHash } from "node:crypto";
import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { inFullRunTurn } from "../packages/project/src/open/full-run.ts";
import { flag, rootOf, suitesFolder } from "./repo-root.mjs";

const AT_ONCE = 3;
const MINUTES = 5;
const DOES_NOT_RUN = "does not run";
const NONE_PASS = "none pass";

const argv = process.argv.slice(2);
const root = rootOf(argv);
const names = argv.filter((word, index) => !word.startsWith("--") && !["--root", "--folder"].includes(argv[index - 1]));

function refuse(message) {
  console.error(`suites: ${message}`);
  process.exit(2);
}

const folder = suitesFolder(argv);
const { milestones, suites, packages } = JSON.parse(readFileSync(join(root, "scripts/suites.json"), "utf8"));
const baselinePath = join(root, "scripts/suites-baseline.json");
const baseline = existsSync(baselinePath) ? JSON.parse(readFileSync(baselinePath, "utf8")) : {};
const unknown = names.filter((name) => !suites[name]);
if (unknown.length) refuse(`no suite ${unknown.join(", ")} in scripts/suites.json`);
for (const [name, { failsInOrg = {} }] of Object.entries(suites)) {
  for (const [method, recording] of Object.entries(failsInOrg)) {
    if (!existsSync(join(root, "packages/conformance/cases", recording))) refuse(`${name} ${method}: no recording ${recording}`);
  }
}
const chosen = names.length ? names : Object.keys(suites);

const packagesOf = (name) => (suites[name].sources ?? []).flatMap((source) => source.match(/=\.\.\/([^/]+)/)?.[1] ?? []);
const clones = { ...suites, ...packages };
const needed = [...new Set(chosen.flatMap((name) => [name, ...packagesOf(name)]))];
const git = (cwd, ...args) => spawnSync("git", args, { cwd, encoding: "utf8", env: { ...process.env, GIT_LFS_SKIP_SMUDGE: "1", GIT_TERMINAL_PROMPT: "0" } });

function clone(name) {
  const { repo, commit } = clones[name];
  const path = join(folder, name);
  mkdirSync(path, { recursive: true });
  const steps = [["init", "--quiet"], ["fetch", "--quiet", "--depth", "1", repo.includes("://") ? repo : `https://github.com/${repo}.git`, commit], ["checkout", "--quiet", "--detach", commit]];
  for (const step of steps) {
    const { status, stderr } = git(path, ...step);
    if (status !== 0) refuse(`${name} could not be cloned: ${stderr.trim()}`);
  }
}

for (const name of needed) {
  const path = join(folder, name);
  if (!existsSync(join(path, ".git"))) {
    if (!flag(argv, "--fetch")) refuse(`no clone of ${name} at ${path}: add --fetch`);
    if (existsSync(path)) refuse(`${path} is no git clone: move it away`);
    clone(name);
  }
  const at = git(path, "rev-parse", "HEAD").stdout.trim();
  if (at !== clones[name].commit) refuse(`${name} at ${path} is on ${at.slice(0, 7)}, not ${clones[name].commit.slice(0, 7)}: move it away and add --fetch`);
  const project = join(path, "sfdx-project.json");
  if (clones[name].folder && !existsSync(project)) writeFileSync(project, JSON.stringify({ packageDirectories: [{ path: clones[name].folder, default: true }] }));
}

function run(name) {
  const { sources = [], flags = [] } = suites[name];
  const args = ["test", "--all", "--json", ...sources.flatMap((source) => ["--source", source]), ...flags];
  return new Promise((done, fail) => {
    const child = spawn(join(root, "bin/napex"), args, { cwd: join(folder, name), env: { ...process.env, NAPEX_NO_RC: "1" }, timeout: MINUTES * 60_000, killSignal: "SIGKILL" });
    let stdout = "", stderr = "";
    child.stdout.on("data", (chunk) => (stdout += chunk));
    child.stderr.on("data", (chunk) => (stderr += chunk));
    child.on("error", fail);
    child.on("close", (status, signal) => {
      if (signal) return done({ name, problem: `stopped after ${MINUTES} minutes` });
      if (status !== 0 && status !== 1) return done({ name, problem: stderr.trim() });
      done({ name, ...resultOf(name, JSON.parse(stdout)) });
    });
  });
}

function resultOf(name, { classes }) {
  const failsInOrg = suites[name].failsInOrg ?? {};
  const open = {};
  const passed = new Set();
  const ran = new Set();
  let total = 0;
  for (const { className, status, methods } of classes) {
    if (status === "empty") continue;
    if (!methods.length) {
      open[className] = DOES_NOT_RUN;
      continue;
    }
    ran.add(className);
    const counted = methods.filter((method) => !failsInOrg[`${className}.${method.name}`]);
    const left = counted.filter((method) => method.outcome !== "Pass").map((method) => method.name).sort();
    total += counted.length;
    for (const method of counted) if (method.outcome === "Pass") passed.add(`${className}.${method.name}`);
    if (left.length) open[className] = left.length === counted.length ? NONE_PASS : left;
  }
  return { total, pass: passed.size, open: Object.fromEntries(Object.entries(open).sort(([a], [b]) => (a < b ? -1 : 1))), passed, ran };
}

function lostOf({ open, passed, ran }, before) {
  if (!before) return [];
  const lost = [];
  for (const [className, now] of Object.entries(open)) {
    const was = before.open[className];
    if (was === DOES_NOT_RUN || was === NONE_PASS && now !== DOES_NOT_RUN) continue;
    if (typeof now === "string") {
      if (now !== was) lost.push(`${className} (${now})`);
      continue;
    }
    lost.push(...now.filter((method) => !was?.includes(method)).map((method) => `${className}.${method}`));
  }
  if (passed.size < before.pass && !lost.length) lost.push(`${before.pass - passed.size} tests that are no longer there, of ${ran.size} classes`);
  return lost;
}

const classesOff = (open) => Object.values(open).filter((state) => state === DOES_NOT_RUN).length;
function sourceHash() {
  const files = git(root, "ls-files", "--cached", "--others", "--exclude-standard", "-z", "--", "bin", "packages", ":!packages/conformance").stdout.split("\0").filter(Boolean);
  const hash = createHash("sha256");
  for (const file of new Set(files)) hash.update(file).update(existsSync(join(root, file)) ? readFileSync(join(root, file)) : "gone");
  return hash.digest("hex");
}

const waiting = [...chosen].sort((a, b) => (baseline[b]?.total ?? 0) - (baseline[a]?.total ?? 0));
const results = {};
const changed = await inFullRunTurn(async () => {
  const before = sourceHash();
  await Promise.all(Array.from({ length: AT_ONCE }, async () => {
    while (waiting.length) {
      const result = await run(waiting.shift());
      results[result.name] = result;
    }
  }));
  return sourceHash() !== before;
});

if (changed) {
  console.error("suites: Napex changed while the suites ran, so the results mix two versions. Run again and leave bin/ and packages/ as they are until it ends.");
  process.exit(1);
}

let failed = false;
let gained = false;
const next = { ...baseline };
for (const [number, title] of Object.entries(milestones)) {
  const members = chosen.filter((name) => String(suites[name].milestone) === number);
  if (!members.length) continue;
  const rows = [];
  let left = 0;
  for (const name of members) {
    const { problem, total, pass, open } = results[name];
    if (problem !== undefined) {
      failed = true;
      rows.push(`  ${name}: ${problem}`);
      continue;
    }
    const before = baseline[name];
    const lost = lostOf(results[name], before);
    const off = classesOff(open);
    left += total - pass;
    rows.push(`  ${pass === total && !off ? "green" : "     "} ${name}: ${pass} of ${total}${off ? `, ${off} classes do not run` : ""}${before && pass !== before.pass ? ` (was ${before.pass})` : ""}`);
    for (const each of lost) rows.push(`        LOST ${each}`);
    if (lost.length) failed = true;
    else {
      gained ||= !before || pass !== before.pass || JSON.stringify(open) !== JSON.stringify(before.open);
      next[name] = { total, pass, open };
    }
  }
  console.log(`${number}. ${title}: ${left} tests left\n${rows.join("\n")}`);
}

if (failed) {
  console.error("suites: a result was lost or a suite did not run. The baseline stays as it is.");
  process.exit(1);
}
if (gained && flag(argv, "--update")) {
  writeFileSync(baselinePath, `${JSON.stringify(Object.fromEntries(Object.keys(suites).filter((name) => next[name]).map((name) => [name, next[name]])), null, 1)}\n`);
  console.log("The baseline is updated.");
} else if (gained) console.log("More passes than the baseline holds: run again with --update.");
