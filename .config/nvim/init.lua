 vim.g.python3_host_prog = '/Users/Shailesh/.local/share/uv/tools/pynvim/bin/python3'
 vim.opt.colorcolumn = "80"
 vim.opt.wrap = true
-- ============================================================
-- PLUGINS
-- ============================================================
vim.pack.add({
  -- Theme
  { src = "https://github.com/neanias/everforest-nvim" },

  -- File explorer
  { src = "https://github.com/stevearc/oil.nvim" },

  -- Icons
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },

  -- LaTeX
  { src = "https://github.com/lervag/vimtex" },

  -- Markdown Previewer
  --{	src = "https://github.com/OXY2DEV/markview.nvim" },

  -- Fuzzy finder
  { src = "https://github.com/junegunn/fzf" },
  { src = "https://github.com/junegunn/fzf.vim" },

  -- LSP
  { src = "https://github.com/neovim/nvim-lspconfig" },

  -- Completion
  { src = "https://github.com/hrsh7th/nvim-cmp" },
  { src = "https://github.com/hrsh7th/cmp-nvim-lsp" },
  { src = "https://github.com/hrsh7th/cmp-buffer" },
  { src = "https://github.com/hrsh7th/cmp-path" },
  { src = "https://github.com/rachartier/tiny-inline-diagnostic.nvim" },

  -- Snippets
  {src = "https://github.com/SirVer/ultisnips" },

  -- Treesitter
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },

  -- Formatting
  { src = "https://github.com/stevearc/conform.nvim" },
})
-- ============================================================
-- THEME
-- ============================================================
vim.o.background = "dark"
require("everforest").setup({
  background = "soft",
})
vim.cmd("colorscheme everforest")

local theme = vim.fn.system("cat ~/.config/kitty/current-theme.conf")
if theme:lower():find("dark") then
  vim.o.background = "dark"
else
  vim.o.background = "light"
end
-- ============================================================
-- VIM OPTIONS
-- ============================================================
vim.o.rnu = true
vim.o.nu = true
vim.o.mouse = 'a'
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = false
vim.o.breakindent = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.wrap = false
vim.o.signcolumn = "yes"
vim.o.winborder = "rounded"
vim.g.mapleader = " "

-- ============================================================
-- KEYMAPS
-- ============================================================
vim.keymap.set('n', '<leader>w', ':write<CR>')
vim.keymap.set('n', '<leader>q', ':quit<CR>')
vim.keymap.set('n', '<leader>o', ':update<CR> :source<CR>')
vim.keymap.set('n', '<leader>f', ':Files<CR>')
vim.keymap.set('n', '<C-k>', ':m .-2<CR>==', { desc = 'Move line up' })
vim.keymap.set('n', '<C-j>', ':m .+1<CR>==', { desc = 'Move line down' })
vim.keymap.set('v', '<C-k>', ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })
vim.keymap.set('v', '<C-j>', ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
vim.keymap.set('n', '<leader>g', function()
  vim.cmd('tabnew | terminal lazygit')
  vim.cmd('startinsert')
end, { desc = 'Lazygit' })

-- ============================================================
-- OIL
-- ============================================================
require("oil").setup({
  view_options = {
    show_hidden = true,
  },
})

-- ============================================================
-- VIMTEX
-- ============================================================
vim.g.vimtex_view_method = 'sioyek'
vim.g.vimtex_view_sioyek_exe = '/Applications/sioyek.app/Contents/MacOS/sioyek'
vim.g.vimtex_view_sioyek_options = '--reuse-window'
vim.g.vimtex_callback_progpath = '/opt/homebrew/bin/nvim'
vim.g.vimtex_compiler_method = "latexmk"
vim.g.vimtex_compiler_latexmk = {
  build_dir = '',
  callback = 1,
  continuous = 1,
  executable = 'latexmk',
  hooks = {},
  options = {
    '-verbose',
    '-file-line-error',
    '-synctex=1',
    '-interaction=nonstopmode',
  },
}
vim.g.vimtex_toc_config = {
  name = 'TOC',
  layers = { 'content', 'todo', 'include' },
  split_width = 25,
  todo_sorted = 0,
  show_help = 1,
  show_numbers = 1,
}
vim.g.vimtex_quickfix_mode = 0
vim.g.vimtex_syntax_conceal = {
  accents = 1,
  ligatures = 1,
  cites = 1,
  fancy = 1,
  spacing = 0,
  greek = 1,
  math_bounds = 0,
  math_delimiters = 1,
  math_fracs = 1,
  math_super_sub = 1,
  math_symbols = 1,
  sections = 0,
  styles = 1,
}

-- ============================================================
-- TREESITTER
-- ============================================================
require("nvim-treesitter").install({
  -- web
  "astro", "html", "css", "javascript", "typescript", "tsx", "json", "yaml",
  -- systems and scripting
  "c", "cpp", "python", "lua", "bash",
  -- docs and neovim internals
  "markdown", "markdown_inline", "vim", "vimdoc", "query",
})

vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
    if lang then pcall(vim.treesitter.start, args.buf, lang) end
  end,
})

-- ============================================================
-- FILETYPES AND INDENTATION
-- ============================================================
vim.filetype.add({ extension = { mdx = "markdown.mdx" } })
vim.treesitter.language.register("markdown", "mdx")

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "astro", "mdx", "markdown.mdx", "javascript", "typescript",
              "typescriptreact", "css", "html", "json", "yaml" },
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.expandtab = true
  end,
})

-- ============================================================
-- LSP
-- ============================================================
vim.lsp.config.basedpyright = {
  cmd = { 'basedpyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'setup.py', 'setup.cfg', 'requirements.txt', 'Pipfile' },
}
vim.lsp.config.lua_ls = {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { '.luarc.json', '.luarc.jsonc', '.luacheckrc', '.stylua.toml', 'stylua.toml', 'selene.toml', 'selene.yml' },
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      diagnostics = { globals = { 'vim' } },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false,
      },
      telemetry = { enable = false },
    }
  }
}
-- shared completion capabilities for every server
vim.lsp.config('*', {
  capabilities = require('cmp_nvim_lsp').default_capabilities(),
})

vim.lsp.enable({
  'basedpyright',  -- Python types and navigation (already configured above)
  'ruff',          -- Python lint and quick fixes
  'clangd',        -- C/C++
  'ts_ls',         -- JavaScript/TypeScript
  'astro',
  'mdx_analyzer',
  'html',
  'cssls',
  'jsonls',
  'lua_ls',        -- already configured above
})


vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'Hover documentation' })
vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, { desc = 'Rename' })
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = 'Code action' })
vim.keymap.set('n', 'gr', vim.lsp.buf.references, { desc = 'References' })
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show diagnostic' })

-- ============================================================
-- FORMATTING
-- ============================================================
require("conform").setup({
  formatters_by_ft = {
    python     = { "ruff_organize_imports", "ruff_format" },
    c          = { "clang_format" },
    cpp        = { "clang_format" },
    lua        = { "stylua" },
    javascript = { "prettier" },
    typescript = { "prettier" },
    html       = { "prettier" },
    css        = { "prettier" },
    json       = { "prettier" },
    yaml       = { "prettier" },
    astro      = { "prettier" },
    markdown   = { "prettier" },
    mdx        = { "prettier" },
  },
})

vim.keymap.set('n', '<leader>cf', function()
  require("conform").format({ lsp_format = "fallback" })
end, { desc = 'Format buffer' })

-- ============================================================
-- INLINE DIAGNOSTICS
-- ============================================================
vim.diagnostic.config({ virtual_text = false })
require("tiny-inline-diagnostic").setup({
    preset = "modern",
})

-- ============================================================
-- COMPLETION
-- ============================================================
local cmp = require('cmp')
cmp.setup({
mapping = cmp.mapping.preset.insert({
  ['<C-Space>'] = cmp.mapping.complete(),
  ['<C-e>'] = cmp.mapping.abort(),
  ['<CR>'] = cmp.mapping.confirm({ select = false }),
}),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'path' },
    { name = 'buffer' },
  }),
})

-- ============================================================
-- SPELLCHECK
-- ============================================================
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "tex", "markdown", "markdown.mdx"},
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = "en_gb"
  end,
})


-- ============================================================
-- GIT STATUSLINE
-- ============================================================
local function git_branch()
  return vim.fn.system("git -C " .. vim.fn.expand("%:h") .. " branch --show-current 2>/dev/null | tr -d '\n'")
end

vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    vim.b.git_branch = git_branch()
  end,
})

vim.o.statusline = " %f %m %= %{b:git_branch} "

-- ============================================================
-- ULTISNIPS
-- ============================================================
vim.g.UltiSnipsExpandTrigger = "<tab>"
vim.g.UltiSnipsJumpForwardTrigger = "<tab>"
vim.g.UltiSnipsJumpBackwardTrigger = "<s-tab>"
