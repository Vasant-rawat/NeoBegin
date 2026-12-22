<div align="center">

# 🚀 Neovim

[![Lua](https://img.shields.io/badge/Built%20with-Lua-blue.svg?style=for-the-badge&logo=lua)](https://lua.org)
[![Neovim](https://img.shields.io/badge/Built%20for-Neovim-green.svg?style=for-the-badge&logo=neovim)](https://neovim.io)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)

![Neovim Screenshot](https://github.com/Vasant-rawat/NeoBegin/blob/main/assets/Screen1.png)
![Neovim Screenshot](https://github.com/Vasant-rawat/NeoBegin/blob/main/assets/Screen2.png)

*A supercharged ⚡ Neovim configuration for the modern developer*

[Key Features](#-key-features) •
[Quick Start](#-quick-start) •
[Keybindings](#-keybindings) •
[Customization](#-customization) •
[Structure](#-structure) •
[Plugins](#-plugins) •
[Troubleshooting](#-troubleshooting)

</div>

## 🚀 Key Features

- **Plugin Management**: Managed by `lazy.nvim` (Modern and fast plugin manager)
- **Autocompletion**: Powered by `nvim-cmp` with `LuaSnip`
- **File Navigation**: `oil.nvim` and `telescope.nvim` + `fff.nvim` (fast fuzzy finder)
- **Syntax Highlighting**: `nvim-treesitter` (main branch)
- **Git Integration**: `vim-fugitive`
- **LSP Support**: Native Neovim 0.11+ `vim.lsp.config` with `mason.nvim` (no lsp-zero)
- **Terminal Integration**: `toggleterm.nvim`
- **Undo History**: `undotree`
- **Quick File Marks**: `harpoon` v2
- **Modern UI**: `gruvbox.nvim` theme with `lualine.nvim` and `bufferline.nvim`
- **Indent Guides**: `indent-blankline.nvim` for better code readability
- **Color Highlighting**: `nvim-colorizer.lua` for CSS and color codes
- **Smear Cursor**: `smear-cursor.nvim` for smooth cursor animation
- **Flutter Support**: `flutter-tools.nvim`

## ⚡ Quick Start

1. **Clone the repository**:
    ```bash
    git clone https://github.com/Vasant-rawat/NeoBegin.git ~/.config/nvim
    ```

2. **Install Nerd Font** (recommended):
    ```bash
    # For example, using FiraCode Nerd Font
    brew tap homebrew/cask-fonts
    brew install --cask font-fira-code-nerd-font
    ```

3. **Start Neovim**:
    ```bash
    nvim
    ```

4. **Sync plugins**:
    Inside Neovim, run:
    ```vim
    :Lazy sync
    ```

5. **Verify installation**:
    Inside Neovim, run:
    ```vim
    :checkhealth
    ```

6. **Patch harpoon** (required fix for Neovim):
    ```bash
    sed -i 's/BufModifiedSet/ModifiedSet/g' ~/.local/share/nvim/lazy/harpoon/lua/harpoon/ui.lua
    ```

## 🎹 Keybindings

### Leader Key: `<Space>`

### File Navigation
| Key | Action |
|-----|--------|
| `<leader>e` | Toggle oil.nvim (file explorer) |
| `<leader>o` | Open oil.nvim |
| `-` | Open parent directory in oil |
| `<leader>ff` | Telescope find files |
| `<leader>fg` | Telescope live grep |
| `<leader>fb` | Telescope buffers |
| `<leader>fh` | Telescope help tags |
| `<leader>fr` | Telescope recent files |
| `<leader>fc` | Telescope colorschemes |
| `ff` | fff.nvim find files (fast) |
| `fg` | fff.nvim live grep (fast) |
| `fz` | fff.nvim fuzzy grep |
| `fc` | fff.nvim search current word |

### Harpoon (Quick File Marks)
| Key | Action |
|-----|--------|
| `<leader>a` | Add current file to harpoon |
| `<C-e>` | Toggle harpoon quick menu |
| `<C-h>` | Jump to harpoon mark 1 |
| `<C-j>` | Jump to harpoon mark 2 |
| `<C-k>` | Jump to harpoon mark 3 |
| `<C-l>` | Jump to harpoon mark 4 |
| `<C-S-P>` | Previous harpoon mark |
| `<C-S-N>` | Next harpoon mark |

### Window Navigation (Alt to avoid harpoon conflict)
| Key | Action |
|-----|--------|
| `<M-h>` | Navigate to left window |
| `<M-j>` | Navigate to bottom window |
| `<M-k>` | Navigate to top window |
| `<M-l>` | Navigate to right window |
| `<C-w>h/j/k/l` | Default window nav (backup) |

### Tab Management (bufferline)
| Key | Action |
|-----|--------|
| `<Tab>` | Next tab |
| `<S-Tab>` | Previous tab |
| `<Leader>1-5` | Go to tab 1-5 |
| `<Leader>$` | Go to last tab |
| `<Leader>x` | Pick tab to close |
| `<Leader>X` | Close other tabs |
| `<Leader>p` | Pick tab to switch |
| `<Leader>tp` | Toggle pin current tab |
| `<Leader>tn` | Create new tab |

### LSP (via LspAttach - buffer local)
| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gr` | Go to references |
| `K` | Show hover information |
| `<leader>ca` | Code actions |
| `<leader>rn` | Rename symbol |
| `<leader>d` | Show diagnostics float |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |
| `<leader>f` | Format buffer |
| `<leader>vws` | Workspace symbol search |
| `<C-h>` | Signature help (insert mode) |

### Completion (nvim-cmp)
| Key | Action |
|-----|--------|
| `<C-p>` | Select previous item |
| `<C-n>` | Select next item |
| `<C-y>` / `<CR>` | Confirm selection |
| `<C-Space>` | Trigger completion |
| `<Tab>` | Next item / expand snippet |
| `<S-Tab>` | Previous item |

### Git (vim-fugitive)
| Key | Action |
|-----|--------|
| `<leader>gs` | Git status |
| `<leader>gb` | Git blame |
| `<leader>gd` | Git diff (vsplit) |

### Terminal (toggleterm.nvim)
| Key | Action |
|-----|--------|
| `<leader>t` | Toggle terminal |
| `<C-\>` | Toggle terminal (insert/normal) |
| `<M-h/j/k/l>` | Navigate from terminal to windows |

### Other
| Key | Action |
|-----|--------|
| `<leader>w` | Save file |
| `<leader>q` | Quit |
| `<leader>h` | Clear search highlights |
| `<leader>u` | Toggle undotree |
| `<leader>s` | Search and replace word under cursor |
| `<S-h>` | Previous buffer |
| `<S-l>` | Next buffer |
| `<leader>x` | Close buffer |

### Visual/Insert Mode
| Key | Action |
|-----|--------|
| `J` / `K` | Move selected lines down/up |
| `<` / `>` | Indent left/right (keeps selection) |
| `<C-s>` | Save file |

## 📂 Structure

```markdown
~/.config/nvim/
├── init.lua              # Main entry point (loads vasant module)
├── lazy-lock.json        # Plugin version lock file
└── lua/
    └── vasant/
        ├── init.lua      # Core configuration loader
        ├── lazy.lua      # Plugin configurations
        ├── remap.lua     # Key mappings
        └── set.lua       # General settings
```

## 🔌 Plugins

### Core
- **lazy.nvim**: Modern plugin manager
- **plenary.nvim**: Required by many plugins
- **nvim-web-devicons**: File icons
- **nui.nvim**: UI components

### UI
- **gruvbox.nvim**: Color scheme (soft contrast, dark)
- **lualine.nvim**: Status line
- **bufferline.nvim**: Buffer tabs (tab mode)
- **indent-blankline.nvim**: Indent guides
- **nvim-colorizer.lua**: Color highlighting
- **smear-cursor.nvim**: Smooth cursor animation
- **noice.nvim**: Better UI for messages/cmdline
- **alpha-nvim**: Startup dashboard
- **which-key.nvim**: Keybinding hints

### Navigation
- **oil.nvim**: File explorer (replaces neo-tree)
- **telescope.nvim**: Fuzzy finder
- **fff.nvim**: Fast fuzzy finder (Rust-based)
- **harpoon**: Quick file navigation (v2, branch harpoon2)

### Development
- **nvim-treesitter**: Syntax highlighting (main branch)
- **nvim-lspconfig**: LSP configuration
- **mason.nvim**: LSP/DAP/linter installer
- **mason-lspconfig.nvim**: Mason integration
- **nvim-cmp**: Autocompletion
- **LuaSnip**: Snippet engine
- **friendly-snippets**: Predefined snippets
- **flutter-tools.nvim**: Flutter development

### Git
- **vim-fugitive**: Git integration

### Terminal
- **toggleterm.nvim**: Terminal integration

### Utilities
- **undotree**: Visual undo history
- **trouble.nvim**: Diagnostics list

## 🎨 Customization

### Colorscheme
The configuration uses `gruvbox.nvim` with `soft` contrast and dark background. Change in `lua/vasant/lazy.lua`:

```lua
require("gruvbox").setup({
    contrast = "soft", -- or "hard", ""
})
vim.cmd.colorscheme("gruvbox")
```

### Adding New Plugins
Edit `lua/vasant/lazy.lua` and add your plugin configuration:

```lua
{
    "username/plugin-name",
    config = function()
        -- Plugin configuration here
    end,
    dependencies = {
        -- Dependencies here
    }
}
```

### Keybindings
Customize keybindings in `lua/vasant/remap.lua`. The configuration uses `<leader>` (Space) as the main prefix key.

### Settings
General Neovim settings in `lua/vasant/set.lua`.

## 🛠️ Requirements

- Neovim >= 0.11.0 (for native `vim.lsp.config` API)
- Git
- A Nerd Font (recommended for icons)
- Node.js (for some LSP servers)
- Python (for some plugins)
- **Rust/Cargo** (optional; only needed if `fff.nvim` must build its binary from source)

## 🔍 Troubleshooting

### Common Issues

1. **Harpoon `BufModifiedSet` error**
    ```bash
    sed -i 's/BufModifiedSet/ModifiedSet/g' ~/.local/share/nvim/lazy/harpoon/lua/harpoon/ui.lua
    ```

2. **Plugin Installation Fails**
    - Run `:Lazy clean`
    - Run `:Lazy sync`
    - Check your internet connection

3. **fff.nvim fails to build**
    - `fff.nvim` first tries to download a prebuilt binary.
    - If that fails and no Rust toolchain is installed, install Rust/Cargo and run `:Lazy sync` again.

4. **Colorscheme Not Working**
    - Ensure `termguicolors` is enabled (set in `set.lua`)
    - Check if your terminal supports true color

5. **LSP Not Working**
    - Run `:Mason` to install LSP servers
    - Check `:LspInfo` for server status
    - Verify file type detection

6. **Performance Issues**
    - Check `:checkhealth`
    - Disable heavy plugins if needed
    - Consider using `lazy.nvim`'s lazy loading

7. **Keymaps not working**
    - Check for conflicts with `<C-h/j/k/l>` (used by harpoon)
    - Window navigation uses `<M-h/j/k/l>` (Alt)

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [lazy.nvim](https://github.com/folke/lazy.nvim) for the amazing plugin manager
- [gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim) for the beautiful theme
- [ThePrimeagen/harpoon](https://github.com/ThePrimeagen/harpoon) for quick file navigation
- All plugin authors for their contributions

---

> **Note**: This config uses native Neovim 0.11+ LSP API (`vim.lsp.config`/`vim.lsp.enable`). If you're on older Neovim, update or use the `lsp-zero` branch.
