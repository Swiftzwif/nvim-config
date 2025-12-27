# Neovim Configuration

Jay's Neovim setup with LSP, completion, and modern plugin management.

## Features

- **Lazy.nvim**: Fast and modern plugin manager
- **LSP**: Language Server Protocol with Mason for easy installation
- **Completion**: nvim-cmp with multiple sources (LSP, buffer, path, snippets)
- **Treesitter**: Advanced syntax highlighting and code understanding
- **File explorer**: nvim-tree for project navigation
- **Fuzzy finder**: Telescope for files, grep, and more
- **Debugging**: nvim-dap for debugging support
- **UI Enhancements**: Bufferline, Lualine, OneDark theme
- **Git integration**: Gitsigns for git diff indicators
- **Terminal**: FloatTerm for integrated terminal

## Requirements

- Neovim >= 0.9.0
- Node.js (for LSP servers)
- ripgrep (for Telescope grep)
- A Nerd Font (for icons)
- Git

### Ubuntu/Debian Installation

```bash
# Neovim
sudo apt install neovim

# Or install latest from PPA
sudo add-apt-repository ppa:neovim-ppa/unstable
sudo apt update
sudo apt install neovim

# Required tools
sudo apt install nodejs npm ripgrep git

# Nerd Font (JetBrains Mono)
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.0.2/JetBrainsMono.zip
unzip JetBrainsMono.zip
fc-cache -fv
```

## Quick Install

```bash
git clone https://github.com/Swiftzwif/nvim-config.git ~/.config/nvim
nvim
```

Plugins will auto-install on first launch via Lazy.nvim.

## Manual Install

```bash
# Clone repository
git clone https://github.com/Swiftzwif/nvim-config.git ~/nvim-config
cd ~/nvim-config

# Run install script
chmod +x install.sh
./install.sh

# Launch Neovim
nvim
```

## Configuration Structure

```
nvim/
├── init.lua                    # Main entry point
├── lazy-lock.json             # Plugin version lock file
├── lua/
│   ├── config/
│   │   ├── colors.lua         # Color scheme settings
│   │   ├── keymaps.lua        # Custom keybindings
│   │   ├── lazy.lua           # Lazy.nvim bootstrap
│   │   └── options.lua        # Neovim options
│   └── plugins/
│       ├── bufdelete.lua      # Buffer deletion utilities
│       ├── bufferline.lua     # Top bufferline configuration
│       ├── floatterm.lua      # Floating terminal
│       ├── lualine.lua        # Status line
│       ├── nvim-cmp.lua       # Completion engine
│       ├── nvim-dap.lua       # Debugging adapter
│       ├── nvim-tree.lua      # File explorer
│       ├── onedark.lua        # OneDark theme
│       ├── telescope.lua      # Fuzzy finder
│       ├── treesitter.lua     # Syntax highlighting
│       └── lsp/
│           ├── lspconfig.lua  # LSP client configurations
│           └── mason.lua      # LSP server manager
```

## Key Mappings

### General

- `<Space>` - Leader key
- `<leader>e` - Toggle file explorer (nvim-tree)
- `<leader>ff` - Find files (Telescope)
- `<leader>fg` - Live grep (Telescope)
- `<leader>fb` - Find buffers (Telescope)
- `<leader>fh` - Find help tags (Telescope)

### LSP

- `gd` - Go to definition
- `gr` - Find references
- `K` - Show hover documentation
- `<leader>rn` - Rename symbol
- `<leader>ca` - Code actions
- `[d` - Previous diagnostic
- `]d` - Next diagnostic

### Completion

- `<C-n>` - Next completion item
- `<C-p>` - Previous completion item
- `<CR>` - Confirm completion
- `<C-Space>` - Trigger completion

### Terminal

- `<leader>t` - Toggle floating terminal
- `<Esc><Esc>` - Exit terminal mode

### Buffers

- `<Tab>` - Next buffer
- `<S-Tab>` - Previous buffer
- `<leader>bd` - Delete buffer (preserves window)

## Plugins Included

### Core
- **lazy.nvim** - Plugin manager
- **plenary.nvim** - Lua utilities (required by many plugins)

### LSP & Completion
- **nvim-lspconfig** - LSP client configurations
- **mason.nvim** - LSP/DAP/Linter installer
- **mason-lspconfig.nvim** - Bridge between Mason and lspconfig
- **nvim-cmp** - Completion engine
- **cmp-nvim-lsp** - LSP completion source
- **cmp-buffer** - Buffer completion source
- **cmp-path** - Path completion source
- **LuaSnip** - Snippet engine
- **cmp_luasnip** - Snippet completion source

### Syntax & UI
- **nvim-treesitter** - Advanced syntax highlighting
- **onedark.nvim** - OneDark color scheme
- **lualine.nvim** - Beautiful status line
- **bufferline.nvim** - Buffer/tab line
- **nvim-web-devicons** - File icons

### Navigation
- **nvim-tree.lua** - File explorer
- **telescope.nvim** - Fuzzy finder
- **telescope-fzf-native.nvim** - FZF sorter for Telescope

### Git
- **gitsigns.nvim** - Git diff indicators in sign column

### Utilities
- **Comment.nvim** - Easy commenting
- **nvim-autopairs** - Auto-close brackets
- **vim-floaterm** - Floating terminal
- **bufdelete.nvim** - Delete buffers without closing windows
- **nvim-dap** - Debugging adapter protocol

## Language Servers

Install language servers using Mason:

```vim
:Mason
```

Common language servers:
- **lua_ls** - Lua
- **pyright** - Python
- **tsserver** - TypeScript/JavaScript
- **rust_analyzer** - Rust
- **gopls** - Go
- **clangd** - C/C++

## Customization

### Change Color Scheme

Edit `lua/config/colors.lua` or `lua/plugins/onedark.lua`.

### Add Custom Keybindings

Edit `lua/config/keymaps.lua`:

```lua
vim.keymap.set('n', '<leader>custom', ':CommandHere<CR>', { desc = 'Description' })
```

### Add More Plugins

Create a new file in `lua/plugins/` or edit existing plugin files.

## Troubleshooting

### Plugins not loading

```vim
:Lazy sync
:Lazy update
```

### LSP not working

```vim
:Mason
:LspInfo
:checkhealth
```

### Icons not showing

Install a Nerd Font and configure your terminal to use it.

### Treesitter highlighting issues

```vim
:TSUpdate
:TSInstall <language>
```

## Updates

Update all plugins:

```vim
:Lazy update
```

Update Treesitter parsers:

```vim
:TSUpdate
```

## License

Personal Neovim configuration - free to use and modify.

## Credits

Built with:
- [Neovim](https://neovim.io/)
- [lazy.nvim](https://github.com/folke/lazy.nvim)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
- [Telescope](https://github.com/nvim-telescope/telescope.nvim)
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- [OneDark](https://github.com/navarasu/onedark.nvim)
