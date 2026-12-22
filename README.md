# Homebrew tap for Sundancer

Install [Sundancer](https://github.com/aeilot/sundancer) on an Apple Silicon Mac or a Linux machine with an x86-64 or ARM64 processor.

```sh
brew install aeilot/tap/sundancer
sundancer --version
brew test aeilot/tap/sundancer
```

If Homebrew requests trust, review [the formula](Formula/sundancer.rb) and the release it references before trusting it.

## Try two workers

The following demo uses Python 3.9 or later, two temporary workers on loopback and no model account.

```sh
prefix="$(brew --prefix aeilot/tap/sundancer)"
python3 -B "$prefix/share/sundancer/examples/agent.py" "$prefix/bin/sundancer"
```

Expect `2 verified results, 0 model calls.` Run `sundancer` to open your own workspace. Enter `/setup` to check Codex and Claude Code, review an installation or sign-in, and choose a default agent. See the [quick start](https://github.com/aeilot/sundancer/blob/main/docs/quick-start.md) or [中文终端指南](https://github.com/aeilot/sundancer/blob/main/docs/tui.md).

## Upgrade

Allow active work to finish, stop workers and controllers and back up each workspace. Use the same release across your devices. Check the [upgrade notes](https://github.com/aeilot/sundancer/blob/main/docs/distribution.md) before reopening an older workspace.

```sh
brew update
brew upgrade aeilot/tap/sundancer
brew test aeilot/tap/sundancer
```

## Release verification

The formula selects a binary archive by operating system and architecture. Homebrew checks the archive's SHA-256 before installing it. Each [upstream release](https://github.com/aeilot/sundancer/releases) includes `sundancer.rb` and `SHA256SUMS`. The formula in this tap matches [the formula published with v1.3.0](https://github.com/aeilot/sundancer/releases/download/v1.3.0/sundancer.rb).

Report installation problems in the [Sundancer issue tracker](https://github.com/aeilot/sundancer/issues).

Distributed under the [MIT License](LICENSE).
