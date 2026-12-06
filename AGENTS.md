# Working on homebrew-whsp

The Homebrew tap for whsp (`brew install whsp-dev/whsp/whsp`). Start with `HANDOFF.md` if it exists (private, git-excluded:
where things stand). When it disagrees with `git log --oneline -20`, the commits win: say so and fix it.

The code, the release archives and what's planned live in the `whsp` repo (`scripts/dist.sh`, `PLAN.md` item R7). This repo
holds only what Homebrew reads: no binaries, no build scripts.

## What lives here

- `Formula/whsp.rb`: the `whsp` command-line client, a prebuilt Kotlin/Native binary for Apple silicon and for Linux on
  x86-64 and arm64, from github.com/whsp-dev/whsp-releases. `whsp-server` is never packaged here: self-hosters build it themselves.
- `Casks/whsp-app.rb`, later: a desktop app, if there is one. Never a cask called `whsp`: a formula and a cask with one name
  make `brew install whsp` ambiguous (Homebrew's `tailscale` / `tailscale-app` and `ollama` / `ollama-app` do the same).
- `README.md`: for people installing. A change to what the formula installs updates it in the same commit.

## Checks before committing

- `brew style .` (RuboCop with Homebrew's rules; lines up to 118 characters).
- A formula change is installed and tested before it's committed, from a throwaway tap, so the real one is never touched:
  ```sh
  brew tap-new --no-git whspcheck/local
  # copy Formula/whsp.rb there; before a release, point url at file:///path/to/whsp-<version>-macos-arm64.tar.gz
  # and set sha256 to what whsp's scripts/dist.sh printed
  brew trust whspcheck/local
  brew audit --strict whspcheck/local/whsp
  brew install whspcheck/local/whsp && brew test whspcheck/local/whsp
  brew uninstall whspcheck/local/whsp && brew untrust whspcheck/local && brew untap whspcheck/local
  ```
  A version parsed from a local path is wrong (`arm64` reads as version `64`); the GitHub release URL parses right.
- After a release: `brew audit --strict --online whsp-dev/whsp/whsp`.
- No private names: `git grep --untracked -n -i -I -E -f .git/info/private-names` finds nothing (the list is local to each
  clone; copy it from the whsp checkout).
- Review the staged diff: nothing the change doesn't need.

## Releasing

1. In whsp: `scripts/dist.sh`, then attach the archives and `SHA256SUMS` from `build/dist` to release `v<version>` at
   github.com/whsp-dev/whsp-releases.
2. Here: the version in the three `url`s and their sha256s from `SHA256SUMS` in `Formula/whsp.rb`, checked as above.
3. Commit `chore(formula): bump whsp to <version>`.

## Commits

- Only commit when asked. Conventional Commits `type(scope): subject`: types `feat` `fix` `refactor` `docs` `build` `ci`
  `chore`; scopes `formula` and `cask`, none when a change spans both or is about the repo. Subject imperative, lower case, 72
  characters at most; a body says why.
- One logical change per commit.
- `TZ=UTC git commit`, as the identity in this clone's git config (a GitHub noreply address, the same as whsp's). No
  `Co-Authored-By`, tool trailers or AI attribution anywhere.
- No personal names, emails, paths, hosts or addresses in files: use stand-ins (`example.com`, `acme`).
- Before ending a session with unfinished work, rewrite `HANDOFF.md` (never `git add` it; under 4 KB): what isn't done or wasn't
  checked, and hazards. Not a history: that's `git log`.
