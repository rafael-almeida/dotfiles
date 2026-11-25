-- Clear named groups so re-sourcing replaces handlers rather than duplicating them.
local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Restore cursor position on file open
autocmd("BufReadPost", {
  group = augroup("restore_cursor", { clear = true }),
  callback = function(args)
    -- Special buffers manage their own cursor. Git reuses COMMIT_EDITMSG, so a saved
    -- position could skip the new subject line and land in the message or commented template.
    if vim.bo[args.buf].buftype ~= "" or vim.bo[args.buf].filetype == "gitcommit" then
      return
    end
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"') -- Last position when leaving this buffer.
    local lcount = vim.api.nvim_buf_line_count(0)
    -- The file may have shrunk since this mark was saved; restoration must not block opening it.
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Check for external edits when returning to Neovim or leaving a terminal.
autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
  group = augroup("check_external_changes", { clear = true }),
  callback = function()
    -- Reload hooks may switch buffers/windows, which the command-line window restricts.
    if vim.fn.getcmdwintype() == "" then
      vim.cmd.checktime()
    end
  end,
})

-- Keep o/O from continuing comments; apply after filetype plugins can reset this option.
autocmd("FileType", {
  group = augroup("disable_comment_on_open", { clear = true }),
  callback = function()
    vim.opt_local.formatoptions:remove("o")
  end,
})

-- Resize split windows evenly in each tab when the terminal size changes
autocmd("VimResized", {
  group = augroup("resize_splits", { clear = true }),
  callback = function()
    -- tabdo leaves the last tab active; return to the original tab afterward.
    local tab = vim.api.nvim_get_current_tabpage()
    vim.cmd("tabdo wincmd =")
    vim.api.nvim_set_current_tabpage(tab)
  end,
})
