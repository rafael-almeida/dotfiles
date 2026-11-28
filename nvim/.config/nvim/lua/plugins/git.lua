local open_diff_file = "<Plug>(CodeDiffOpenFile)"
local diff_hunk_textobject = "<Plug>(CodeDiffHunkTextobject)"

return {
  -- Mark added, changed, and deleted lines beside the text and let you preview changes to the file.
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPost", "BufNewFile" },
    cmd = "Gitsigns",
    dependencies = { "folke/trouble.nvim" }, -- Show hunk lists in Trouble when using Gitsigns' list commands.
    opts = {},
    keys = {
      { "<leader>gb", "<cmd>Gitsigns blame<cr>", desc = "Show Git blame for current file" },
    },
  },

  -- Review changes across files, commits, and branches; stage hunks and resolve merge conflicts.
  {
    "esmuellert/codediff.nvim",
    version = "^4.0.0",
    build = "./build.sh", -- Compile the diff engine locally instead of downloading its prebuilt binary.
    cmd = "CodeDiff",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- Show file type icons in the changed-file explorer.
    opts = {
      explorer = {
        position = "left",
        width = 20,
        initial_focus = "explorer",
        focus_on_select = true, -- Press Enter to move into the modified pane.
        auto_open_on_cursor = true, -- Preview files as you move through the list.
      },
      keymaps = {
        view = {
          -- Enter on a file in the explorer focuses its diff. Press Enter again in the diff
          -- pane to open the file for editing and close the diff.
          --
          -- CodeDiff checks for key conflicts during setup. Assigning Enter directly to the
          -- open-file action (gf by default) would make CodeDiff drop the default Enter
          -- bindings in the explorer and history. Our Enter handler calls the <Plug> alias.
          open_in_prev_tab = { "gf", open_diff_file },
          close_on_open_in_prev_tab = true, -- Close the diff after opening the file in the editor.
          -- Keep ih as the hunk text object (yih yanks a hunk). Give it a <Plug> alias
          -- that CodeDiff installs only in the original and modified buffers. The Enter
          -- handler checks for this alias to decide when to open the file.
          hunk_textobject = { "ih", diff_hunk_textobject },
        },
      },
    },
    config = function(_, opts)
      require("codediff").setup(opts)

      -- A diff pane and an editor tab can show the same file. Use the hunk alias
      -- to identify diff panes - CodeDiff removes it when you leave its tab and
      -- adds it back when you return.
      --
      -- CodeDiff installs diff_hunk_textobject only in the original and modified diff panes.
      -- The explorer and history handle Enter through their own buffer-local mappings.
      vim.keymap.set("n", "<CR>", function()
        -- "o" searches operator-pending mappings, such as the ih part of yih.
        local in_diff_pane = vim.fn.maparg(diff_hunk_textobject, "o") ~= ""
        if in_diff_pane then
          return open_diff_file
        end
        return "<CR>"
      end, { expr = true, desc = "Open file from a CodeDiff pane" })

      local group = vim.api.nvim_create_augroup("codediff_config", { clear = true })

      -- Ignore Shift-H and Shift-L in the CodeDiff explorer to prevent
      -- accidently replacing it with an open file.
      vim.api.nvim_create_autocmd("FileType", {
        group = group,
        pattern = "codediff-explorer",
        callback = function(event)
          vim.keymap.set(
            "n",
            "H",
            "<Nop>",
            { buffer = event.buf, desc = "Ignore Shift-H in CodeDiff explorer" }
          )
          vim.keymap.set(
            "n",
            "L",
            "<Nop>",
            { buffer = event.buf, desc = "Ignore Shift-L in CodeDiff explorer" }
          )
        end,
      })

      -- Bufferline can appear/disappear as CodeDiff previews files.
      -- Hide the tabline while a diff is active to prevent resizing.

      local diff_tabs = {}
      -- showtabline is global. Save it so editor tabs regain their previous tabline
      -- visibility when you switch away from a diff or close it.
      local saved_showtabline
      local function hide_tabline(refresh_saved_value)
        if diff_tabs[vim.api.nvim_get_current_tabpage()] then
          if saved_showtabline == nil or refresh_saved_value then
            saved_showtabline = vim.o.showtabline
          end
          vim.o.showtabline = 0
        end
      end
      local function restore_tabline()
        if saved_showtabline ~= nil then
          vim.o.showtabline = saved_showtabline
          saved_showtabline = nil
        end
      end

      vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = "CodeDiffOpen",
        callback = function(event)
          diff_tabs[event.data.tabpage] = true
          hide_tabline()
        end,
      })
      vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = "CodeDiffClose",
        callback = function(event)
          diff_tabs[event.data.tabpage] = nil
          if event.data.tabpage == vim.api.nvim_get_current_tabpage() then
            restore_tabline()
          end
        end,
      })
      vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = "LazyLoad",
        callback = function(event)
          if event.data == "bufferline.nvim" then
            -- Bufferline can set showtabline for the first time after a diff opens at startup.
            hide_tabline(true)
          end
        end,
      })
      vim.api.nvim_create_autocmd("TabLeave", { group = group, callback = restore_tabline })
      vim.api.nvim_create_autocmd({ "BufAdd", "TabEnter" }, {
        group = group,
        callback = function()
          -- Run after Bufferline has updated the global tabline setting.
          vim.schedule(hide_tabline)
        end,
      })
    end,
    keys = {
      { "<leader>gd", "<cmd>CodeDiff<cr>", desc = "Review Git changes" },
      { "<leader>gh", "<cmd>CodeDiff history %<cr>", desc = "View current file history" },
      { "<leader>gH", "<cmd>CodeDiff history<cr>", desc = "View repository history" },
    },
  },

  -- Annotate diffs or files with review comments and export the feedback as Markdown for a coding agent.
  {
    "georgeguimaraes/review.nvim",
    cond = false, -- Pause Review because it interferes with CodeDiff (e.g., moves focus out of the explorer on open).
    version = "^1.12.0",
    event = "VeryLazy", -- Restore saved notes when opening files, before the first :Review command.
    cmd = "Review",
    dependencies = {
      "esmuellert/codediff.nvim", -- Display the diffs being reviewed.
      "MunifTanjim/nui.nvim", -- Build the review comment popups.
    },
    opts = {
      keymaps = {
        send_sidekick = false, -- Export to the clipboard; Sidekick is not installed.
      },
    },
    keys = {
      { "<leader>rr", "<cmd>Review<cr>", desc = "Review working tree with comments" },
      { "<leader>rC", "<cmd>Review commits<cr>", desc = "Pick commits to review" },
      { "<leader>rb", "<cmd>Review branch<cr>", desc = "Pick branch to review" },
      -- A colon preserves the selected line range for notes added in Visual mode.
      { "<leader>rc", ":Review note<cr>", mode = { "n", "x" }, desc = "Add review comment" },
      { "<leader>re", "<cmd>Review edit<cr>", desc = "Edit review comment" },
      { "<leader>rD", "<cmd>Review delete<cr>", desc = "Delete review comment" },
      { "<leader>rl", "<cmd>Review list<cr>", desc = "List review comments" },
      { "<leader>rp", "<cmd>Review preview<cr>", desc = "Preview review feedback" },
      { "<leader>rx", "<cmd>Review export<cr>", desc = "Copy review feedback to clipboard" },
      { "<leader>rd", "<cmd>Review close<cr>", desc = "Copy feedback and finish review" },
    },
  },
}
