return {
  -- Browse directories as editable buffers and manage files by editing their names.
  {
    "stevearc/oil.nvim",
    version = "2.*",
    lazy = false,                                     -- Upstream recommends startup loading so directory arguments work reliably.
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- Add file type icons to directory listings.
    opts = {
      keymaps = {
        ["<C-x>"] = { "actions.select", opts = { horizontal = true }, desc = "Open in a horizontal split" },
        ["gR"] = { "actions.refresh", desc = "Refresh directory" },
      },
      view_options = {
        show_hidden = true,
        -- Keep dotfiles visible without listing Git internals or dependency trees.
        is_always_hidden = function(name)
          return name == ".git" or name == "node_modules"
        end,
      },
    },
    keys = {
      {
        "<leader>n",
        "<cmd>Oil<cr>",
        desc = "Open parent directory",
      },
    },
  },

  -- Find files and open buffers, search text across the project, and browse help or Git history.
  {
    "folke/snacks.nvim",
    version = "2.*",
    lazy = false,                                     -- Upstream recommends early setup; feature modules load when used.
    priority = 1000,                                  -- Set up after the theme and before session restoration.
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- Add file type icons to search results.
    opts = {
      picker = {
        enabled = true,
        config = function(opts)
          -- Open every picker in Normal mode so j/k navigate results; press i to type a search.
          -- Run the picker's own on_show callback first, since some pickers use it to select a result.
          local on_show = opts.on_show
          opts.on_show = function(picker)
            if on_show then
              on_show(picker)
            end
            vim.cmd.stopinsert()
          end
        end,
        layouts = {
          default = {
            layout = { width = 0.95, height = 0.95, [2] = { width = 0.70 } },
          },
        },
      },
    },
    keys = {
      {
        "<leader>ff",
        function()
          Snacks.picker.files({ hidden = true })
        end,
        desc = "Find files, including hidden files",
      },
      {
        "<leader>fh",
        function()
          Snacks.picker.help()
        end,
        desc = "Find help",
      },
      {
        "<leader>fk",
        function()
          Snacks.picker.keymaps()
        end,
        desc = "Find mappings",
      },
      {
        "<leader>fg",
        function()
          Snacks.picker.grep()
        end,
        desc = "Search text",
      },
      {
        "<leader>fw",
        function()
          Snacks.picker.grep_word()
        end,
        desc = "Search word under cursor",
      },
      {
        "<leader>gc",
        function()
          Snacks.picker.git_log()
        end,
        desc = "Find Git commits",
      },
      {
        "<leader>gs",
        function()
          Snacks.picker.git_status()
        end,
        desc = "Find Git changes",
      },
    },
  },
}
