# custom-word-spin

> Custom spinner words for Claude Code. Because what you read while waiting matters.

Claude Code shows action verbs in its spinner while thinking. `custom-word-spin` lets you swap those defaults for curated theme packs — motivational quotes, dev humor, zen vibes, Korean words, and more — or mix several packs together.

*Community project, not affiliated with Anthropic.*

## Install

```bash
git clone https://github.com/reyka6/custom-word-spin.git
cd custom-word-spin
./bin/custom-word-spin list
```

Put it on your PATH to use it anywhere (optionally with a short `cws` alias):

```bash
ln -s "$(pwd)/bin/custom-word-spin" /usr/local/bin/custom-word-spin
alias cws=custom-word-spin   # add to ~/.zshrc or ~/.bashrc
```

Windows: run it from Git Bash or WSL. In Git Bash, `ln -s` makes a copy instead of a link, so add the folder to your PATH instead:

```bash
echo "export PATH=\"\$PATH:$(pwd)/bin\"" >> ~/.bashrc
```

### Requirements

- `bash` and `jq` — `brew install jq` / `apt install jq` / `winget install jqlang.jq`

## Usage

```bash
# See all available themes
custom-word-spin list

# Preview a theme with animation
custom-word-spin preview zen

# Install a theme (replaces default verbs)
custom-word-spin install motivation

# Install a theme (append to defaults)
custom-word-spin install dev-humor --mode append

# Mix multiple themes
custom-word-spin mix coffee zen stoic

# See what's currently set
custom-word-spin current

# Back to defaults
custom-word-spin reset
```

## Themes

| Theme | Language | Description |
|-------|----------|-------------|
| `motivation` | 🌐 EN | Words that fuel your drive |
| `dev-humor` | 🌐 EN | The lighter side of shipping code |
| `zen` | 🌐 EN | Calm your mind while the machine thinks |
| `philosophy` | 🌐 EN | Deep thoughts for idle CPU cycles |
| `stoic` | 🌐 EN | Marcus Aurelius approved |
| `startup` | 🌐 EN | Move fast, break things, iterate |
| `nature` | 🌐 EN | Natural world rhythms |
| `poetic` | 🌐 EN | Fragments of beauty between keystrokes |
| `coffee` | 🌐 EN | For the caffeine-powered developer |
| `korean` | 🇰🇷 KO | 한국어 동사로 채운 스피너 |

## Create your own theme

Add a JSON file to the themes directory:

```json
{
  "name": "My Theme",
  "description": "A theme that speaks to me.",
  "lang": "en",
  "verbs": [
    "Dreaming",
    "Building",
    "Shipping"
  ]
}
```

```bash
# Find themes directory
custom-word-spin themes-dir

# Or set a custom directory
export CWS_THEMES_DIR=~/my-themes
custom-word-spin list
```

## How it works

`custom-word-spin` writes to `~/.claude/settings.json`, setting the `spinnerVerbs` field:

```json
{
  "spinnerVerbs": {
    "mode": "replace",
    "verbs": ["Believing", "Growing", "Persevering"]
  }
}
```

Restart Claude Code after installing a theme to see the changes.

## Contributing

PRs welcome! Add your theme as a JSON file in `themes/` and open a pull request.

## License

MIT
