# homebrew-tap

Homebrew formulae by NikolaVetnic.

```bash
brew install nikolavetnic/tap/lbt
```

| Formula | Description |
| ------- | ----------- |
| [`lbt`](Formula/lbt.rb) | Norwegian/English translator CLI backed by a local LibreTranslate container ([source](https://github.com/NikolaVetnic/libretranslate-cli)) |

## Releasing a new `lbt` version

1. Bump `version` in the tool's `pyproject.toml` and `src/lbt/__init__.py`, commit, then tag and push: `git tag v0.2.0 && git push origin v0.2.0`.
2. Update the formula's `url` and `sha256`:
   ```bash
   brew bump-formula-pr --url=https://github.com/NikolaVetnic/libretranslate-cli/archive/refs/tags/v0.2.0.tar.gz nikolavetnic/tap/lbt
   ```
   Or by hand: `curl -sL <tarball url> | shasum -a 256`, edit `Formula/lbt.rb`, commit and push.
