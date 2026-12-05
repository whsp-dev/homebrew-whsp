# Homebrew tap for whsp

[whsp](https://whsp.dev/) is end-to-end encrypted push notifications: the server only ever sees ciphertext.

```sh
brew install whsp-dev/whsp/whsp
```

Or tap it first: `brew tap whsp-dev/whsp`, then `brew install whsp`.

## What's here

| Name       | Kind    | Installs                                                                  |
| ---------- | ------- | ------------------------------------------------------------------------- |
| `whsp`     | formula | The `whsp` command-line client                                            |
| `whsp-app` | cask    | Not yet: the name kept for a desktop app, if there is one                 |

The desktop app gets its own name because a formula and a cask called the same would make `brew install whsp` ambiguous;
Homebrew's own `tailscale` / `tailscale-app` and `ollama` / `ollama-app` work the same way.

## The CLI

`whsp login` signs this Mac in through your browser; `whsp pub` and `whsp sub` send and read notifications. It talks to
`https://whsp.dev` unless you pass `--server` or set `WHSP_SERVER`. `whsp --help` has the rest.

The relay, `whsp-server`, isn't packaged here: to run your own, build it from the
[whsp repo](https://github.com/whsp-dev/whsp).

## Requirements

A Mac with Apple silicon. Linux will follow.

## Releasing

1. In `whsp`: `scripts/dist.sh <version>` builds `build/dist/whsp-<version>-macos-arm64.tar.gz` and prints its sha256.
2. Attach the archive to the GitHub release `v<version>`.
3. Here: set the version in `url` and the printed `sha256` in `Formula/whsp.rb`, then
   `brew audit --strict --online whsp-dev/whsp/whsp`, `brew install whsp-dev/whsp/whsp` and `brew test whsp`.
