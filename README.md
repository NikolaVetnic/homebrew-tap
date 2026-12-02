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
2. Open a pull request that updates the formula's `url` and `sha256`:
   ```bash
   brew bump-formula-pr --url=https://github.com/NikolaVetnic/libretranslate-cli/archive/refs/tags/v0.2.0.tar.gz nikolavetnic/tap/lbt
   ```
   Or by hand: `curl -sL <tarball url> | shasum -a 256`, edit `Formula/lbt.rb` on a branch and open a pull request.
   Don't push formula changes straight to `main`: only pull requests get bottles.
3. The pull request's `brew test-bot` check builds and tests bottles for macOS 15 Sequoia and macOS 26 Tahoe (Apple silicon).
4. When it is green, publish instead of merging:
   ```bash
   gh workflow run publish.yml -R NikolaVetnic/homebrew-tap -f pull_request=<number>
   ```
   (or Actions > brew pr-pull > Run workflow). It uploads the bottle to GitHub Packages,
   adds the `bottle do` block to the formula, pushes to `main` and closes the pull request.
   `brew install` then downloads the bottle instead of building, so it needs no up-to-date Xcode.
