# 💤 My Neovim Config

My personal Neovim configuration built with **Lua** and **lazy.nvim**.

Minimal, aesthetic and focused on productivity and modern development.

## 📸 Screenshots

### Dashboard
![Dashboard](assets/dashboard.png)

### Editor / LSP
![Editor](assets/editor.png)

## ✨ Features

- **Plugin Manager:** lazy.nvim
- **LSP:** nvim-lspconfig + Mason
- **Syntax Highlighting:** nvim-treesitter
- **Formatting:** conform.nvim
- **Autocompletion:** nvim-cmp + LuaSnip
- **Dashboard:** snacks.nvim
- **File Explorer:** neo-tree.nvim
- **Fuzzy Finder:** telescope.nvim
- **Buffers:** barbar.nvim
- **Terminal:** toggleterm.nvim
- **Sessions:** persistence.nvim
- **Statusline:** lualine.nvim
- **Notifications:** nvim-notify

## 🧩 Supported Languages

| Language | LSP | Formatter |
|---|---|---|
| Lua | lua_ls | stylua |
| JavaScript / TypeScript | vtsls | prettier |
| React / Next.js / Express | vtsls | prettier |
| Rust | rust_analyzer | rustfmt |
| C / C++ | clangd | clang-format |
| Go | gopls | gofmt |
| Astro | astro | prettier |
| Svelte | svelte | prettier |
| HTML / CSS | html / tailwindcss | prettier |
| JSON | jsonls | prettier |
| Markdown | marksman | prettier |

## 📋 Requirements

- Neovim 0.11+
- Git
- Node.js and npm
- ripgrep
- fd
- C compiler
- Nerd Font (recommended)

### Arch Linux

```bash
sudo pacman -S --needed \
  neovim git nodejs npm \
  ripgrep fd tree-sitter-cli \
  gcc unzip curl wl-clipboard
```

## 🚀 Installation

**1. Clone the repository**

```bash
git clone https://github.com/noldee/nvim-config.git ~/.config/nvim
```

**2. Open Neovim**

```bash
nvim
```

`lazy.nvim` will automatically install the plugins on first launch.

**3. Install LSP servers**

Inside Neovim, run:

```vim
:Mason
```

Or install them individually:

```vim
:MasonInstall lua_ls clangd rust_analyzer gopls vtsls tailwindcss marksman astro svelte html emmet_language_server eslint jsonls prismals
```

**4. Install formatters**

```vim
:MasonInstall stylua prettier rustfmt clang-format
```

Restart Neovim after installation.

## ⌨️ Keymaps

Leader key: `<Space>`

| Shortcut | Action |
|---|---|
| `<C-n>` | Toggle Neo-tree |
| `<leader>e` | Focus Neo-tree |
| `<leader>ff` | Find files |
| `<leader>fw` | Search text |
| `<leader>of` | Recent files |
| `<leader>fc` | Change colorscheme |
| `<leader>lp` | LSP document symbols |
| `<Tab>` / `<S-Tab>` | Next / Previous buffer |
| `<leader>x` | Close buffer |
| `<leader>/` | Toggle comment |
| `<C-a>` | Select all |
| `<C-s>` | Save file |
| `<leader>ft` | Format buffer |
| `<leader>tr` | Toggle terminal |
| `<leader>ts` | Horizontal terminal |
| `<leader>tv` | Vertical terminal |
| `<leader>tf` | Floating terminal |

## 🔧 Useful Commands

| Command | Description |
|---|---|
| `:Lazy` | Plugin manager |
| `:Mason` | LSP and tool installer |
| `:LspInfo` | LSP information |
| `:ConformInfo` | Formatter information |
| `:checkhealth` | Health check |

---

**Made with ❤️ and Neovim.**
