local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false

-- Appearance
opt.termguicolors = true
opt.signcolumn = "yes" -- Reserve space so diagnostic signs do not shift the text.
opt.cursorline = true
opt.colorcolumn = "80,120"
opt.wrap = false

-- Spelling (off by default; Markdown turns it on). Use zg to add a word and z= for suggestions.
opt.spelllang = "en_us"

-- Scrolling
opt.scrolloff = 8

-- Splits
opt.splitright = true
opt.splitbelow = true

-- System
-- Keep normal editing separate from the system clipboard; use "+y and "+p explicitly.
opt.clipboard = ""
opt.mouse = "a"
opt.undofile = true

-- Restore project buffers, layouts, folds, and local options without saving global settings or mappings.
opt.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

-- Timing (milliseconds)
opt.updatetime = 250 -- Idle delay for CursorHold events and swapfile writes.
opt.timeoutlen = 300 -- Wait for the rest of a mapped key sequence.
