// Reads the arguments the repository scripts share: `--root <folder>` checks another folder than this repo, `--folder <folder>` holds the clones of the public suites.
import { homedir } from "node:os";
import { join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

export const flag = (argv, name) => argv.includes(name);

const valueOf = (argv, name) => (argv.includes(name) ? argv[argv.indexOf(name) + 1] : undefined);

export const suitesFolder = (argv) => resolve(valueOf(argv, "--folder") ?? join(process.env.NAPEX_CACHE_DIR ?? join(homedir(), ".cache", "napex"), "suites"));

export function rootOf(argv) {
  const at = argv.indexOf("--root");
  return at === -1 ? fileURLToPath(new URL("..", import.meta.url)) : resolve(argv[at + 1]);
}
