# dotfiles

My personal configuration files for macOS.

## What's inside

- **Shell:** [Zsh](.zshrc) with Oh My Zsh, and [Starship](.config/starship.toml)
- **Terminal:** [Rex](.config/rex)
- **Editor:** [Neovim](.config/nvim) with LazyVim
- **Tools:** [Git](.config/git), [btop](.config/btop), [superfile](.config/superfile) and [tuicr](.config/tuicr)
- **Look:** Catppuccin Mocha and JetBrains Mono

## Installation

For a fresh Mac with Apple silicon.

> [!IMPORTANT]
> If you aren't me, change the name, email and `ghq` root in
> `.config/git/config` after cloning. Otherwise your commits will use my name.

1. Install [Homebrew](https://brew.sh), which also installs Git, and load it:

   ```sh
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   eval "$(/opt/homebrew/bin/brew shellenv)"
   ```

   Skip the installer's "Next steps". The `.zprofile` here already covers them.

2. Install the tools and apps these files configure:

   ```sh
   brew install btop eza fd fzf ghq git git-lfs neovim ripgrep starship stow superfile tuicr zoxide
   brew install --cask font-jetbrains-mono font-jetbrains-mono-nerd-font rex-app
   ```

3. Clone this repository:

   ```sh
   # This is where ghq keeps my repositories. Any folder works, such as ~/.dotfiles,
   # but don't move it later: the links point here.
   git clone https://github.com/iyadzargar/dotfiles.git ~/Developer/github.com/iyadzargar/dotfiles
   cd ~/Developer/github.com/iyadzargar/dotfiles
   ```

4. Link the files into the home folder:

   ```sh
   # Without this folder, Stow would link ~/.config itself to this repository.
   mkdir -p ~/.config
   stow .
   ```

   If Stow reports a conflict, move the existing file away and run `stow .` again.

5. Install [Oh My Zsh](https://ohmyz.sh) and its plugins, keeping the linked `.zshrc`:

   ```sh
   sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
   git clone https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
   git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
   ```

6. Open a new terminal. Neovim installs its plugins the first time it starts.

### Rex

Rex can't read app settings from its config file yet, so apply them once:

1. Import `~/.config/rex/themes/Catppuccin Mocha` from
   **Settings > Themes > Import Theme**.
2. Run **Apply App Settings** from the command palette (`Shift+Cmd+P`).
