<h1 align="center">dotfiles</h1>
<p align="center">
    Personal dotfiles and system setup automation.
</p>
<br>

<p><div align="center" width="100%">

OS | Terminal | Editor | Shell
---|---|---|---
[macOS](https://www.apple.com)/[Ubuntu](https://ubuntu.com/download)| [rex](https://www.superlogical.com/rex)/[ghostty](https://ghostty.org)/[tmux](http://linuxcommand.org/lc3_man_pages/tmux1.html) | [neovim](https://github.com/neovim/neovim) | [zsh](https://www.zsh.org)

</div></p>

## 1. Installation

Clone the repo, then run the installer:

```bash
git clone git@github.com:duclos-cavalcanti/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

## 2. Tools

- **fzf**
- **ripgrep**
- **fd** _(find)_
- **eza** _(ls)_
- **bat** _(cat)_

## 3. Theming

Schemes are YAML in `theme/schemes/` (not stowed; see `andromeda.yaml`). Each has
two blocks: **terminal** (16 ANSI colors + UI, verbatim → ghostty) and **base16**
(`base00`–`base0F` → nvim/mini.base16). Both render into one `custom` slot.

```bash
./theme/theme.sh <scheme>   # activate; then reload ghostty, restart nvim
./theme/theme.sh            # show active + list available
```

Seed a new scheme's terminal block from a built-in ghostty theme (`ghostty
+list-themes`): `cat /Applications/Ghostty.app/Contents/Resources/ghostty/themes/<name>`.

## 4. License

Released under the MIT license. See [LICENSE](LICENSE).

---
<p align="center">
<a href="LICENSE">
  <img src="https://img.shields.io/badge/license-MIT-blue.svg" />
</a>
<a>
  <img src="https://img.shields.io/github/languages/code-size/duclos-cavalcanti/dotfiles.svg" />
</a>
<a>
  <img src="https://img.shields.io/github/commit-activity/m/duclos-cavalcanti/dotfiles.svg" />
</a>
</p>
