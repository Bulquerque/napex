// Stops a release whose tag, notes or documented version pins are not ready: `node scripts/check-tag.mjs v0.1.0`.

import { existsSync, readFileSync } from "node:fs";

const [tag = ""] = process.argv.slice(2);
const { version } = JSON.parse(readFileSync(new URL("../package.json", import.meta.url), "utf8"));

if (tag !== `v${version}`) {
  console.error(`The tag ${tag} does not match the version in package.json: the tag of ${version} is v${version}.`);
  process.exit(1);
}

const notes = `.github/release-notes/${tag}.md`;
if (!existsSync(new URL(`../${notes}`, import.meta.url))) {
  console.error(`The release has no notes: write ${notes} from .github/release-notes/TEMPLATE.md.`);
  process.exit(1);
}

const ciPage = "docs/how-to/run-in-ci.md";
const pins = [
  [ciPage, /^[ \t]*version:[ \t]+(\S+)[ \t]*\r?$/gm, "the GitHub Action example"],
  [ciPage, /@napex\/cli@([^\s`]+)/g, "the npm install example"],
  [".github/ISSUE_TEMPLATE/not-implemented.yml", /^[ \t]*placeholder:[ \t]+(\d\S*)[ \t]*\r?$/gm, "the version placeholder"],
];
for (const [file, pattern, example] of pins) {
  const versions = [...readFileSync(new URL(`../${file}`, import.meta.url), "utf8").matchAll(pattern)].map((match) => match[1]);
  if (!versions.length || versions.some((pin) => pin !== version)) {
    console.error(`The release has an outdated version pin: ${file}, ${example}, must name ${version}.`);
    process.exit(1);
  }
}
