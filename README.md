# homebrew-cast-ledger

Homebrew tap for [cast-ledger](https://github.com/ek33450505/cast-ledger) — tamper-evident, SHA-256-stamped session receipts + an optional provenance hash-chain over your Claude Code execution record (`cast.db`).

## Install

```bash
brew tap ek33450505/cast-ledger
brew install cast-ledger
cast-ledger --last 1
```

The formula symlinks `cast-ledger` into `$(brew --prefix)/bin`, so it's on your PATH the moment install completes.

## Uninstall

```bash
brew uninstall cast-ledger
brew untap ek33450505/cast-ledger
```

## See also

- [cast-ledger](https://github.com/ek33450505/cast-ledger) — source repo
- [claude-agent-team](https://github.com/ek33450505/claude-agent-team) — full CAST framework
- [The full CAST ecosystem](https://github.com/ek33450505/claude-agent-team#the-cast-ecosystem)
