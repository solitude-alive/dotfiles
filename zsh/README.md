# Zsh Configuration

Personal Zsh shell configuration with Oh My Zsh, Powerlevel10k theme, and useful plugins.

## What It Does

This setup will configure your Zsh environment with the following:

1. **Oh My Zsh**: A delightful framework for managing your Zsh configuration
2. **Powerlevel10k Theme**: A fast and highly customizable Zsh theme with a beautiful powerline prompt
3. **Plugins**:
   - `git`: Git aliases and functions
   - `zsh-autosuggestions`: Fish-like autosuggestions for Zsh
   - `zsh-syntax-highlighting`: Syntax highlighting for commands
4. **Custom Aliases**: Shared aliases in `.zsh_aliases.common`, plus platform-specific ones in `.zsh_aliases.mac` / `.zsh_aliases.linux`
5. **Local Configuration**: Support for machine-specific settings via `.zshrc.local`

## Installation

Run the installation script from this directory:

```bash
./install.sh
```

The script will:
- Install Oh My Zsh (if not already installed)
- Download Powerlevel10k theme
- Install zsh-autosuggestions and zsh-syntax-highlighting plugins
- Create symbolic links for `.zsh_aliases.common`, `.zsh_aliases` and `.p10k.zsh` in your home directory
- Update `~/.zshrc` to source the custom `init.zsh` configuration
- Create an empty `~/.zshrc.local` file for your local customizations

**Note**: Existing configuration files will be automatically backed up with a timestamp before being replaced.

## Files

- `init.zsh`: Main Zsh configuration entry point, loaded by `~/.zshrc`
- `.zsh_aliases.common`: Shared cross-platform command aliases (linked to `~/.zsh_aliases.common`)
- `.zsh_aliases.mac` / `.zsh_aliases.linux`: Platform-specific command aliases (linked to `~/.zsh_aliases`)
- `.p10k.mac.zsh` / `.p10k.linux.zsh`: Platform-specific Powerlevel10k theme configuration (linked to `~/.p10k.zsh`)
- `install.sh`: Installation script that sets up everything automatically

## Customization

For machine-specific or personal settings, edit `~/.zshrc.local`. This file is sourced automatically and won't be tracked in the repository.

`init.zsh` loads files in this order (later ones override earlier ones):

1. `~/.p10k.zsh`
2. `~/.zsh_aliases.common`
3. `~/.zsh_aliases`
4. `~/.zshrc.local`

Anything other tools append to `~/.zshrc` runs after all of the above.

**Upgrading**: after pulling changes that add or rename linked files, re-run `./install.sh` to refresh the symlinks.

## Applying Changes

After installation or making changes, restart your terminal or run:

```bash
source ~/.zshrc
```
