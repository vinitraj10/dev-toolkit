# dev-toolkit

A collection of developer productivity plugins and scripts.

## Plugins

### git-push-notify

Smart `git push` wrapper that times the push, sends an iTerm2 notification, and auto-opens the PR creation page in your browser.

**What it does:**

- Pushes the current branch to origin
- Times the entire push (including pre-push hooks)
- Opens the PR creation page in your default browser on success
- Sends an iTerm2 notification with branch name and last commit message
- Shows a clear error message on failure

**Usage:**

```sh
gp              # push current branch to origin
gp -u origin feature/xyz   # pass any git push args
```

**Output:**

```
🚀 Pushing misc/my-feature to origin...
⏳ Pre-push hooks running (lint, typecheck, tests, build)...

✅ Push complete — misc/my-feature in 42s
🔗 Opening PR creation page...
```

Works with GitHub, Bitbucket, and GitLab.

## Installation

### Prerequisites

- [oh-my-zsh](https://ohmyz.sh/)
- macOS (uses `open` for browser — swap with `xdg-open` for Linux)

### Setup

```sh
git clone https://github.com/<your-username>/dev-toolkit.git ~/personal/dev-toolkit
cd ~/personal/dev-toolkit
./install.sh
```

Then add the plugin(s) to your `~/.zshrc`:

```sh
plugins=(git git-push-notify)
```

Reload your shell:

```sh
source ~/.zshrc
```

### Manual install (single plugin)

```sh
ln -s ~/personal/dev-toolkit/oh-my-zsh/plugins/git-push-notify ~/.oh-my-zsh/custom/plugins/git-push-notify
```

## Adding new plugins

1. Create a directory under `oh-my-zsh/plugins/<plugin-name>/`
2. Add `<plugin-name>.plugin.zsh` inside it
3. Run `./install.sh` to symlink (or symlink manually)
4. Add the plugin name to `plugins=()` in `~/.zshrc`

## Structure

```
dev-toolkit/
├── install.sh                     # Symlinks plugins into oh-my-zsh
├── oh-my-zsh/plugins/             # oh-my-zsh custom plugins
│   └── git-push-notify/
├── scripts/                       # Standalone shell scripts
└── hooks/                         # Reusable git hooks
```
