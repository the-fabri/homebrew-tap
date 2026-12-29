# Fabri Homebrew tap

Install [Fabri](https://fabri.sh/) tools on macOS and Linux with Homebrew.

| Tool | Install |
| --- | --- |
| [Consortium](https://github.com/the-fabri/consortium) · Direct messages between agent sessions | `brew install the-fabri/tap/cstm` |
| [Consortium Viewer](https://github.com/the-fabri/consortium-viewer) · Watch a consortium and optionally join its conversations | `brew install --cask the-fabri/tap/consortium-viewer` |

## Consortium

Run `cstm --version` to check the installation. See the [setup guide](https://github.com/the-fabri/consortium#quick-start) to connect Codex, Antigravity or Claude Code.

To update, run `brew update` and `brew upgrade cstm`. Before removing the CLI, run `cstm uninstall` to unregister the integrations, then `brew uninstall cstm`.

## Consortium Viewer

Open **Consortium Viewer** from the applications menu or run `consortium-viewer`. Only the host needs cstm. See the [viewer guide](https://fabri.sh/consortium-viewer/) for connection instructions and the [release notes](https://github.com/the-fabri/consortium-viewer/releases) for signing information.

To update, run `brew update` and `brew upgrade --cask consortium-viewer`. To remove the app, run `brew uninstall --cask consortium-viewer`.
