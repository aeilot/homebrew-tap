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
python3 -B "$prefix/share/sundancer/examples/cluster.py" "$prefix/bin/sundancer"
```

Expect `8 verified results`, `8 attempts` and `0 model calls`. The first client submits the batch and exits. A second read-only session collects the results. To keep dispatching after the submitting machine goes offline, configure a [replicated mission](https://github.com/aeilot/sundancer/blob/v2.0.0/docs/cluster.md) before submitting and keep a majority of voters online.

Run `sundancer` to open your own workspace. Use `/pair` on two nearby machines to connect them. Start in Chat and use **Shift+Tab** to select Plan. Discuss a goal in `/chat ci`, inspect the proposed targets and review each permission separately.

- Open `/setup` to check Codex and Claude Code. Use `/model` for a saved choice or `@` for a single message. See [agent selection](https://github.com/aeilot/sundancer/blob/v2.0.0/docs/pilot.md) for Gemini CLI and OpenCode.
- Run `sundancer init` and `sundancer ci --preview` in a supported project. Inspect the file list and target devices before sharing. See [project CI](https://github.com/aeilot/sundancer/blob/v2.0.0/docs/projects.md) and [pipeline inputs](https://github.com/aeilot/sundancer/blob/v2.0.0/docs/pipeline-inputs.md).
- Use [the CI and GPU examples](https://github.com/aeilot/sundancer/blob/v2.0.0/docs/daily.md) with the files in `$prefix/share/sundancer/examples`. Check the device and snapshot in the preview before starting.
- Reopen `/tracking` for active tasks and approvals. The [recovery guide](https://github.com/aeilot/sundancer/blob/v2.0.0/docs/troubleshooting.md) explains how to retrieve existing results after a local copy failed.

See the [quick start](https://github.com/aeilot/sundancer/blob/v2.0.0/docs/quick-start.md) or [中文介绍](https://github.com/aeilot/sundancer/blob/v2.0.0/README.zh-CN.md).

## Upgrade

Finish active work, stop controllers, workers and MCP clients, and back up each complete workspace with its SQLite sidecars. Check the [2.0 migration and recovery guide](https://github.com/aeilot/sundancer/blob/v2.0.0/docs/distribution.md#upgrade-from-174) before upgrading. Update participating workers and voters before using replicated queues. Version 1.7.4 cannot open a mission once a 2.0 cluster entry or snapshot has reached it. Restore matching backups offline and reconcile later attempts, revocations and spent grants before reconnecting.

```sh
brew update
brew upgrade aeilot/tap/sundancer
brew test aeilot/tap/sundancer
sundancer --version
sundancer node status
```

Run `sundancer node status` with your usual `SUNDANCER_HOME`. If an older managed worker is still running, let its tasks finish, then run `sundancer restart` or confirm `/restart` in the terminal. Start foreground or custom workers with their original arguments.

## Release verification

The formula selects a binary archive by operating system and architecture. Homebrew checks the archive's SHA-256 before installing it. Each [upstream release](https://github.com/aeilot/sundancer/releases) includes `sundancer.rb` and `SHA256SUMS`. The formula in this tap matches [the formula published with v2.0.0](https://github.com/aeilot/sundancer/releases/download/v2.0.0/sundancer.rb).

Report installation problems in the [Sundancer issue tracker](https://github.com/aeilot/sundancer/issues).

Distributed under the [MIT License](LICENSE).
