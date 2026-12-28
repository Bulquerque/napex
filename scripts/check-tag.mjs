// Stops a release whose tag is not the package's version, or that has no notes in .github/release-notes: `node scripts/check-tag.mjs v0.1.0`.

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
