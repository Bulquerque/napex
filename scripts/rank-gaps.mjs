import { spawn } from "node:child_process";
import { existsSync, readdirSync } from "node:fs";
import { join, resolve } from "node:path";
import { flag, rootOf } from "./repo-root.mjs";

const AT_ONCE = 4;
const root = rootOf(process.argv);
const [first] = process.argv.slice(2);
if (!first || first.startsWith("--")) {
  console.error("usage: npm run rank-gaps -- <folder of project clones> [--json]");
  process.exit(2);
}
const folder = resolve(first);
const projects = readdirSync(folder).filter((name) => existsSync(join(folder, name, "sfdx-project.json"))).sort();

const gapsOf = (name) =>
  new Promise((done, fail) => {
    const child = spawn(join(root, "bin/napex"), ["gaps", "--all", "--json"], { cwd: join(folder, name), env: { ...process.env, NAPEX_NO_RC: "1" } });
    let stdout = "", stderr = "";
    child.stdout.on("data", (chunk) => (stdout += chunk));
    child.stderr.on("data", (chunk) => (stderr += chunk));
    child.on("error", fail);
    child.on("close", (status) => done(status === 0 || status === 1 ? { name, missing: JSON.parse(stdout).missing } : { name, problem: stderr.trim() }));
  });

const answers = [];
const waiting = [...projects];
await Promise.all(Array.from({ length: AT_ONCE }, async () => {
  while (waiting.length) answers.push(await gapsOf(waiting.shift()));
}));

function ownerOf(feature) {
  const name = feature.replace(/\(.*$/, "");
  return name.startsWith("new ") ? name.slice(4) : name.slice(0, name.lastIndexOf("."));
}

const owners = new Map();
for (const { name, missing = [] } of answers) {
  for (const { feature, direct, reached } of missing) {
    const owner = ownerOf(feature);
    const entry = owners.get(owner) ?? { features: new Set(), projects: new Map() };
    const most = entry.projects.get(name) ?? { direct: 0, reached: 0 };
    entry.features.add(feature);
    entry.projects.set(name, { direct: Math.max(most.direct, direct), reached: Math.max(most.reached, reached) });
    owners.set(owner, entry);
  }
}
const total = (entry, key) => [...entry.projects.values()].reduce((sum, each) => sum + each[key], 0);
const ranked = [...owners]
  .map(([owner, entry]) => ({ owner, direct: total(entry, "direct"), reached: total(entry, "reached"), projects: [...entry.projects.keys()].sort(), features: [...entry.features].sort() }))
  .sort((a, b) => b.direct - a.direct || b.reached - a.reached || a.owner.localeCompare(b.owner));
const skipped = answers.filter(({ problem }) => problem !== undefined).map(({ name, problem }) => ({ name, problem })).sort((a, b) => a.name.localeCompare(b.name));

if (flag(process.argv, "--json")) console.log(JSON.stringify({ projects: projects.length - skipped.length, skipped, ranked }, null, 2));
else {
  console.log("direct\treached\tprojects\tclass\tmissing");
  for (const each of ranked) console.log([each.direct, each.reached, each.projects.length, each.owner, each.features.join(", ")].join("\t"));
  for (const { name, problem } of skipped) console.error(`skipped ${name}: ${problem}`);
}
if (skipped.length === projects.length) process.exitCode = 1;
