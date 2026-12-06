# Homebrew tap for whsp

[whsp](https://whsp.dev/) is end-to-end encrypted push notifications: the server only ever sees ciphertext.

```sh
brew install whsp-dev/whsp/whsp
```

Or tap it first: `brew tap whsp-dev/whsp`, then `brew install whsp`.

## What's here

| Name       | Kind    | Installs                                                                  |
| ---------- | ------- | ------------------------------------------------------------------------- |
| `whsp`     | formula | The `whsp` command-line client, with its licence and third-party licences |
| `whsp-app` | cask    | Not yet: the name kept for a desktop app, if there is one                 |

The desktop app gets its own name because a formula and a cask called the same would make `brew install whsp` ambiguous;
Homebrew's own `tailscale` / `tailscale-app` and `ollama` / `ollama-app` work the same way.

## The CLI

`whsp login` signs this machine in through your browser; `whsp pub` and `whsp sub` send and read notifications. It talks to
`https://whsp.dev` unless you pass `--server` or set `WHSP_SERVER`. `whsp --help` has the rest.

The relay, `whsp-server`, isn't packaged here: to run your own, build it from the
[whsp repo](https://github.com/whsp-dev/whsp).

## Requirements

A Mac with Apple silicon, or Linux on x86-64 or arm64 with [Homebrew on Linux](https://docs.brew.sh/Homebrew-on-Linux).

## Releasing

1. In `whsp`: `scripts/dist.sh` builds the archives for macOS arm64 and Linux x64 and arm64 at `whsp.version`, with
   `SHA256SUMS`, the macOS one signed and notarised; they're attached to whsp's
   [release](https://github.com/whsp-dev/whsp/releases) `v<version>`.
2. Here: the version in the three `url`s and the sha256s from `SHA256SUMS` in `Formula/whsp.rb`, then
   `brew audit --strict --online whsp-dev/whsp/whsp`, `brew install whsp-dev/whsp/whsp` and `brew test whsp`.
