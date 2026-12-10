-- =====================================================
--              NEOVIM MASTER CONFIG
-- =====================================================
-- SECTIONS:
--   PLUGINS
--   PALETTE
--   SETTINGS
--   KEYMAPS
--   LSP
--   AIRLINE
--   OIL
--   VIM VISUAL MULTI

-- =====================================================
-- PLUGINS
-- =====================================================

local plug = vim.fn['plug#']

vim.call('plug#begin')

-- Airline
plug('vim-airline/vim-airline')
plug('vim-airline/vim-airline-themes')

-- Theme
plug('Shatur/neovim-ayu')
plug('scottmckendry/cyberdream.nvim')
plug('ellisonleao/gruvbox.nvim')
plug('rebelot/kanagawa.nvim')

-- Telescope
plug('nvim-lua/plenary.nvim')
plug('nvim-telescope/telescope.nvim')

-- LSP
plug('neovim/nvim-lspconfig')

-- Bracket pairs
plug('jiangmiao/auto-pairs')

-- File Explorer
plug('stevearc/oil.nvim')

-- Sublime Text style find and replace
plug('MagicDuck/grug-far.nvim')

-- Undo tree visualizer
plug('jiaoshijie/undotree')

-- Sublime text/VS code style multiple cursors
plug('mg979/vim-visual-multi')

-- Git
plug('NeogitOrg/neogit')

-- Smoother scrolling
plug('declancm/cinnamon.nvim')

vim.call('plug#end')

-- =====================================================
-- PALETTE (cyberdream — commented out, kept for reference)
-- =====================================================
-- local p = require('cyberdream.colors').default
-- for key, value in pairs(p) do
-- 	vim.g['palette_' .. key] = value
-- end


-- =====================================================
-- SETTINGS
-- =====================================================

vim.opt.background = 'dark'
vim.cmd('colorscheme kanagawa')

vim.opt.relativenumber 	= true
vim.opt.number         	= true
vim.o.cursorline 	= true

-- Add a vertical line separator between line numbers/signs and text
vim.opt.signcolumn 	= "yes"
vim.opt.statuscolumn 	= "%s %l │ "

-- Show tabs and file status + open file name on top
vim.opt.showtabline 	= 2
vim.opt.laststatus  	= 2

vim.opt.scrolloff 	= 8

-- Auto-equalize split sizes when opening or closing a window
vim.opt.equalalways	= true

vim.opt.encoding 	= 'utf-8'

-- Some servers have issues with backup files, see #649
vim.opt.backup		= false
vim.opt.writebackup	= false

vim.opt.smartindent 	= true

vim.opt.termguicolors	= true

-- Prevents cursor from changing from solid rectangle
vim.opt.guicursor 	= ''

vim.opt.undofile 	= true

-- Allows incrementing/decrementing letters
vim.opt.nrformats:append("alpha")

-- Real tabs, 4 wide
vim.opt.tabstop     = 4
vim.opt.shiftwidth  = 4
vim.opt.softtabstop = 0
vim.opt.expandtab   = false

-- Prevent Python ftplugin from overriding indent settings
vim.g.python_recommended_style = 0

-- Wrap lines at column 80
vim.opt.wrap		= true
vim.opt.textwidth	= 80
vim.opt.formatoptions:append('t')  -- auto-wrap text at textwidth

-- Enforce formatoptions after filetype plugins override them
vim.api.nvim_create_autocmd('FileType', {
	pattern = '*',
	callback = function()
		vim.opt_local.formatoptions:append('tp')
	end,
})

-- Python files use spaces to match black's output.
vim.api.nvim_create_autocmd('FileType', {
	pattern = 'python',
	callback = function()
		vim.opt_local.expandtab = true
	end,
})

-- Disables in-editor error diagnostics
vim.diagnostic.config({
	virtual_text = false,
	signs = false,
	underline = false,
	update_in_insert = false,
})

-- =====================================================
-- KEYMAPS
-- =====================================================

vim.g.mapleader = ' '

local map = vim.keymap.set

-- Switch to next/previous buffer
map('n', '<leader>bn', ':bn<CR>')
map('n', '<leader>bp', ':bp<CR>')

-- Open new buffer
map('n', '<leader>be', ':e ')

-- Close buffer
map('n', '<leader>bc', ':bw')

-- Fuzzy finder
map('n', '<leader>F',  '<cmd>Telescope find_files<CR>')
map('n', '<leader>fb', '<cmd>Telescope buffers<CR>')

-- Open oil.nvim
map('n', '<leader>e', '<cmd>Oil<CR>')

-- Open Grug-Far find and replace in new buffer
map('n', '<leader>G', function()
	require('grug-far').open()
	vim.schedule(function()
		vim.cmd('only')
	end)
end)

-- Open Grug-Far find and replace for word under cursor in new buffer
map('n', '<leader>*', function()
	require('grug-far').open({ prefills = { search = vim.fn.expand('<cword>') } })
	vim.schedule(function()
		vim.cmd('only')
	end)
end)

-- Open Undotree visualizer
map('n', '<leader>z', function() require('undotree').toggle() end)

-- Open Neogit
map('n', '<leader>N', '<cmd>Neogit<CR>')

-- =====================================================
-- LSP
-- =====================================================

vim.opt.updatetime = 300
vim.opt.signcolumn = 'yes'

-- Prevent the built-in vim.lsp.completion autotrigger from selecting the first item
vim.opt.completeopt = { 'menuone', 'noselect', 'popup' }

vim.diagnostic.config({
	virtual_text = false,
	signs        = true,
	underline    = true,
})

-- Toggle diagnostic virtual text with <leader>td
local diagnostics_enabled = false
map('n', '<leader>td', function()
	diagnostics_enabled = not diagnostics_enabled
	vim.diagnostic.config({
		virtual_text = diagnostics_enabled,
	})
	vim.notify('Diagnostic messages ' .. (diagnostics_enabled and 'enabled' or 'disabled'))
end)

local on_attach = function(client, bufnr)
	client.server_capabilities.semanticTokensProvider = nil
	local opts = { buffer = bufnr, silent = true }

	local completion_provider = client.server_capabilities.completionProvider

	if completion_provider then
		local trigger_characters = {}

		for character in ('abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_'):gmatch('.') do
			table.insert(trigger_characters, character)
		end

		completion_provider.triggerCharacters = completion_provider.triggerCharacters or {}
		vim.list_extend(completion_provider.triggerCharacters, trigger_characters)

		vim.lsp.completion.enable(true, client.id, bufnr, { autotrigger = true })
		map('i', '<C-Space>', vim.lsp.completion.get, opts)
	end

	map('n', 'gd',          vim.lsp.buf.definition,      opts)
	map('n', 'gy',          vim.lsp.buf.type_definition,  opts)
	map('n', 'gi',          vim.lsp.buf.implementation,   opts)
	map('n', 'gr',          vim.lsp.buf.references,        opts)
	map('n', 'K',           vim.lsp.buf.hover,             opts)
	map('n', '<leader>rn',  vim.lsp.buf.rename,            opts)
	map('n', '<leader>ac',  vim.lsp.buf.code_action,       opts)
	map('n', '<leader>f',   vim.lsp.buf.format,            opts)
	map('n', '[g',          vim.diagnostic.goto_prev,      opts)
	map('n', ']g',          vim.diagnostic.goto_next,      opts)

	map('i', '<Tab>', function()
		return vim.fn.pumvisible() == 1 and '<C-n>' or '<Tab>'
	end, { buffer = bufnr, expr = true })
	map('i', '<S-Tab>', function()
		return vim.fn.pumvisible() == 1 and '<C-p>' or '<S-Tab>'
	end, { buffer = bufnr, expr = true })
end

vim.api.nvim_create_autocmd('FileType', {
	pattern = { 'c', 'cpp' },
	callback = function()
		vim.lsp.start({
			name      = 'clangd',
			cmd       = { 'clangd' },
			on_attach = on_attach,
			root_dir  = vim.fs.root(0, { '.git', 'Makefile', 'compile_commands.json' }),
		})
	end,
})

vim.api.nvim_create_autocmd('FileType', {
	pattern = { 'python' },
	callback = function()
		vim.lsp.start({
			name      = 'pylsp',
			cmd       = { 'pylsp' },
			on_attach = on_attach,
			root_dir  = vim.fs.root(0, { '.git', 'setup.py', 'pyproject.toml' }),
		})
	end,
})

vim.api.nvim_create_autocmd('FileType', {
	pattern = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
	callback = function()
		vim.lsp.start({
			name      = 'ts_ls',
			cmd       = { 'typescript-language-server', '--stdio' },
			on_attach = on_attach,
			root_dir  = vim.fs.root(0, { 'package.json', 'tsconfig.json', 'jsconfig.json', '.git' }),
		})
	end,
})

-- =====================================================
-- AIRLINE
-- =====================================================

-- vim.g.airline_theme = 'cyberdream_custom'
vim.g.airline_theme = 'nord_minimal'
vim.g['airline#extensions#tabline#enabled']      = 1
vim.g['airline#extensions#tabline#show_buffers'] = 1
vim.g['airline#extensions#tabline#show_tabs']    = 0
vim.g['airline#extensions#tabline#fnamemod']     = ':t'
vim.g['airline#extensions#tabline#formatter']    = 'unique_tail'
vim.g['airline#extensions#tabline#left_sep']        = ''
vim.g['airline#extensions#tabline#left_alt_sep']    = ''
vim.g['airline#extensions#tabline#buf_label_first'] = 0
vim.g['airline#extensions#tabline#buflnr_max']      = 0
vim.g['airline#extensions#tabline#show_bufnr']      = 0
vim.g['airline#extensions#tabline#show_close_button'] = 0
vim.g['airline#extensions#tabline#tabs_label']      = ''
vim.g['airline#extensions#tabline#buffers_label']   = ''

-- =====================================================
-- GRUG-FAR
-- =====================================================
require("grug-far").setup({
	engines = {
		ripgrep = {
			extraArgs = '--no-ignore --hidden'
		}
	}
})


-- =====================================================
-- OIL
-- =====================================================
require("oil").setup({
	default_file_explorer = true,
	buf_options = {
		buflisted = true,
		bufhidden = "hide"
	},
	watch_for_changes = true,
	view_options      = { show_hidden = true },
	float = {
		padding     = 2,
		max_width   = 0.8,
		max_height  = 0.8,
		border      = 'rounded',
		win_options = { winblend = 0 },
	},
	preview_split = "auto"
})

-- This ai-generated block makes oil not open a bajillion new
-- buffers every time you navigate to a different directory
vim.api.nvim_create_autocmd('BufEnter', {
	pattern = 'oil://*',
	callback = function(args)
		-- delete previous oil buffer when entering a new one
		for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
			if bufnr ~= args.buf
				and vim.bo[bufnr].filetype == 'oil'
				and vim.api.nvim_buf_is_valid(bufnr) then
				vim.api.nvim_buf_delete(bufnr, { force = true })
			end
		end
	end,
})


-- =====================================================
-- CINNAMON
-- =====================================================
require('cinnamon').setup({
	keymaps = {
		basic = true,
		extra = false,
	},
})

-- =====================================================
-- VIM VISUAL MULTI
-- =====================================================
vim.g.VM_theme = 'codedark'

