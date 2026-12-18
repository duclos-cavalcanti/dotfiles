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

## 3. Themes

Color schemes for rex + ghostty + nvim, driven by `theme/theme.sh` and 
examples found in `theme/schemes/` as YAML files.

```bash
./theme/theme.sh <scheme>   # activate
./theme/theme.sh            # list
# ghostty +list-themes to visualize
# cat /Applications/Ghostty.app/Contents/Resources/ghostty/themes/<name>
```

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
