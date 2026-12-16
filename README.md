# Clona Homebrew Tap

Homebrew formula of the [Clona CLI](https://github.com/clonahq/clona-cli), for macOS and Linux on arm64 and amd64.

```bash
brew install clonahq/tap/clona
clona doctor
```

Upgrade with `brew upgrade clona`, remove with `brew uninstall clona`.

The macOS binaries are signed with an Apple Developer ID and notarized by Apple.

## Updating the formula

`Formula/clona.rb` is written by `scripts/render-formula.sh VERSION [CHECKSUMS_FILE]` from the `checksums.txt` of that
clona-cli release. clona-cli's release workflow runs it for each release tag, never for a pre-release, and pushes the
result as jjclona with a deploy key; the `Update formula` workflow runs it by hand for a given tag. Both download from
`CLONA_DOWNLOAD_BASE`, by default `https://github.com/clonahq/clona-cli/releases`.

## License

[MIT](LICENSE)
