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

local function check_external_changes()
  -- Reload hooks may switch buffers/windows, which the command-line window restricts.
  if vim.fn.getcmdwintype() == "" then
    vim.cmd.checktime()
  end
end

local external_changes = augroup("check_external_changes", { clear = true })

-- Check immediately when returning to Neovim or leaving a terminal.
autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
  group = external_changes,
  callback = check_external_changes,
})

local function reload_unmodified_buffers()
  if vim.fn.getcmdwintype() ~= "" then
    return
  end

  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if
      vim.api.nvim_buf_is_loaded(buf)
      and #vim.fn.win_findbuf(buf) > 0
      and vim.bo[buf].buftype == ""
      and not vim.bo[buf].modified
      and vim.fn.getbufvar(buf, "&autoread") == 1
    then
      -- Check one buffer at a time to avoid prompting about unsaved edits while typing.
      vim.cmd.checktime({ count = buf })
    end
  end
end

-- Check once a second so files also reload while another Kitty pane has focus.
autocmd("VimEnter", {
  group = external_changes,
  once = true,
  callback = function()
    vim.fn.timer_start(1000, reload_unmodified_buffers, { ["repeat"] = -1 })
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

-- Keep these mappings with the Kitty state that controls when they receive keys.
if vim.env.KITTY_WINDOW_ID then
  local directions = { h = "left", j = "down", k = "up", l = "right" }

  local function in_editor_split()
    return vim.api.nvim_win_get_config(0).relative == "" and vim.fn.getcmdwintype() == ""
  end

  for key, direction in pairs(directions) do
    local lhs = "<C-" .. key .. ">"
    vim.keymap.set("n", lhs, function()
      if in_editor_split() then
        return "<Cmd>wincmd " .. key .. "<CR>"
      end
      return lhs
    end, { expr = true, desc = "Focus split " .. direction })
  end

  -- Kitty reads this terminal user variable to decide which keys to pass through.
  local function publish_keys(keys)
    local sequence = "\27]1337;SetUserVar=nvim_split_keys"
    if keys ~= "" then
      sequence = sequence .. "=" .. vim.base64.encode(keys)
    end
    vim.api.nvim_ui_send(sequence .. "\7")
  end

  local active = true
  local function refresh()
    if not active then
      return
    end
    -- Pass keys through to editing modes, the command line, and floating pickers.
    if vim.api.nvim_get_mode().mode ~= "n" or not in_editor_split() then
      publish_keys("hjkl")
      return
    end

    local current = vim.fn.winnr()
    local keys = {}
    for key in pairs(directions) do
      local neighbor = vim.fn.winnr(key)
      if neighbor > 0 and neighbor ~= current then
        keys[#keys + 1] = key
      end
    end
    publish_keys(table.concat(keys))
  end

  local group = augroup("kitty_navigation", { clear = true })
  autocmd(
    { "VimEnter", "UIEnter", "WinNew", "WinEnter", "TabEnter", "WinResized", "ModeChanged", "CmdwinEnter" },
    { group = group, callback = refresh }
  )

  -- These events run before the window is removed.
  autocmd({ "WinClosed", "CmdwinLeave" }, {
    group = group,
    callback = function()
      vim.schedule(refresh)
    end,
  })

  autocmd({ "VimLeavePre", "VimSuspend" }, {
    group = group,
    callback = function()
      active = false
      publish_keys("")
    end,
  })

  autocmd("VimResume", {
    group = group,
    callback = function()
      active = true
      refresh()
    end,
  })
end
