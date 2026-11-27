return {
  -- Browse directories as editable buffers and manage files by editing their names.
  {
    "stevearc/oil.nvim",
    version = "2.*",
    lazy = false,                                     -- Upstream recommends startup loading so directory arguments work reliably.
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- Add file type icons to directory listings.
    opts = {
      keymaps = {
        -- Let Kitty and Neovim use Ctrl-h/l for split navigation.
        ["<C-h>"] = vim.env.KITTY_WINDOW_ID and false,
        ["<C-l>"] = vim.env.KITTY_WINDOW_ID and false,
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

  -- Find files and open buffers, search text across the project, browse help or Git history, and show images in the editor.
  -- November 2026: No commits since May 2026; watch for maintenance updates.
  {
    "folke/snacks.nvim",
    version = "2.*",
    lazy = false,                                     -- Upstream recommends early setup; feature modules load when used.
    priority = 1000,                                  -- Set up after the theme and before session restoration.
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- Add file type icons to search results.
    opts = {
      -- Preview images and Mermaid diagrams on demand to avoid fetching URLs on open.
      image = { enabled = true, doc = { enabled = false } },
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

  -- Read definitions, declarations, implementations, and references in floating windows without leaving the current file.
  -- November 2026 trial: See whether code previews make navigation easier.
  {
    "rmagatti/goto-preview",
    branch = "main", -- Current LSP fixes are newer than the latest tag; the lockfile pins this revision.
    dependencies = {
      -- November 2026: Logger has no commits since March 2025; watch for maintenance updates.
      "rmagatti/logger.nvim", -- Provide the logging utility recommended by upstream.
      "folke/snacks.nvim",    -- Choose references through the existing vim.ui.select picker.
    },
    opts = {
      -- vim.ui.select waits for Snacks to close before opening the preview, keeping window cleanup reliable.
      references = { provider = "default" },
    },
    keys = {
      {
        "gpd",
        function()
          require("goto-preview").goto_preview_definition()
        end,
        desc = "Preview definition",
      },
      {
        "gpt",
        function()
          require("goto-preview").goto_preview_type_definition()
        end,
        desc = "Preview type definition",
      },
      {
        "gpi",
        function()
          require("goto-preview").goto_preview_implementation()
        end,
        desc = "Preview implementation",
      },
      {
        "gpD",
        function()
          require("goto-preview").goto_preview_declaration()
        end,
        desc = "Preview declaration",
      },
      {
        "gpr",
        function()
          require("goto-preview").goto_preview_references()
        end,
        desc = "Preview references",
      },
      {
        "gP",
        function()
          require("goto-preview").close_all_win()
        end,
        desc = "Close preview windows",
      },
    },
  },

  -- Explore callers, callees, supertypes, and subtypes in an expandable tree with code previews.
  -- Each hierarchy requires support from the attached language server.
  {
    "retran/meow.yarn.nvim",
    version = "0.1.*",
    main = "meow.yarn", -- The Lua module lives under meow/yarn rather than the repository name.
    cmd = "MeowYarn",
    dependencies = {
      { "MunifTanjim/nui.nvim", version = "0.4.*" }, -- Build the hierarchy and preview windows.
      "folke/trouble.nvim",                          -- Display hierarchy selections in Trouble instead of the quickfix window.
    },
    opts = {},
    keys = {
      { "<leader>hc", "<cmd>MeowYarn call callers<cr>", desc = "Explore callers" },
      { "<leader>hC", "<cmd>MeowYarn call callees<cr>", desc = "Explore callees" },
      { "<leader>ht", "<cmd>MeowYarn type super<cr>",   desc = "Explore supertypes" },
      { "<leader>hT", "<cmd>MeowYarn type sub<cr>",     desc = "Explore subtypes" },
      { "<leader>hl", "<cmd>MeowYarn last<cr>",         desc = "Reopen last hierarchy" },
    },
  },
}
