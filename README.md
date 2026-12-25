# Homebrew tap

[ai-filesystem-access](https://github.com/mborchuk/ai-filesystem-access) gives AI
assistants access to only the local folders you choose. On macOS or Linux:

```bash
brew install mborchuk/tap/ai-filesystem-access
```

Upgrade with `brew upgrade ai-filesystem-access`, then restart your AI clients.

The formula installs the binaries of the GitHub release and checks their SHA-256.
Please report problems [in the main repository](https://github.com/mborchuk/ai-filesystem-access/issues).

## After a release

Run `./update.sh <version>`, open a pull request, and merge it when `test` passes.
