# Homebrew tap

[Homebrew](https://brew.sh) formulas for my tools.

| Formula | What it does |
|---|---|
| [`ramcap`](https://github.com/SauravKanchan/ramcap) | Runs a command with a memory cap that covers everything it starts |

```sh
brew install SauravKanchan/tap/ramcap
```

## Updates

Once a day, [a workflow](.github/workflows/update.yml) looks for a new `ramcap` release. It compares the checksum, tests the install on macOS, and opens a pull request. It never merges.

GitHub switches off the daily run after 60 days without activity in this repository. To switch it on again and check now:

```sh
gh workflow enable update.yml --repo SauravKanchan/homebrew-tap
gh workflow run update.yml --repo SauravKanchan/homebrew-tap
```
