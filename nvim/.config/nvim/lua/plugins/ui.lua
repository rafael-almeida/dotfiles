return {
  -- Apply the Tokyo Night color scheme to Neovim and supported plugin interfaces.
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000, -- Apply the theme before other startup plugins set highlights.
    opts = {
      style = "night",
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd("colorscheme tokyonight")
    end,
  },

  -- Show the current mode, file information, Git changes, and diagnostics in a status line.
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = {
      "nvim-tree/nvim-web-devicons", -- Add file type icons to the status line.
      "folke/tokyonight.nvim",       -- Supply the configured statusline theme.
    },
    opts = {
      options = {
        theme = "tokyonight",
        component_separators = "|",
        section_separators = "",
        globalstatus = true, -- Show one shared statusline across splits. By default, each split has its own.
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "encoding", "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },

  -- Display open buffers as tabs with indicators for errors and warnings.
  -- November 2026: No code updates since January 2025; consider mini.tabline if this continues.
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- Add file type icons to buffer tabs.
    opts = {
      options = {
        diagnostics = "nvim_lsp",
        always_show_bufferline = false, -- Hide the buffer tabs when only one buffer is open. By default, they are always shown.
      },
    },
  },

  -- Render Markdown headings, lists, tables, and code blocks with styling and icons while you read.
  {
    "MeanderingProgrammer/render-markdown.nvim",
    version = "8.*",
    ft = "markdown",
    dependencies = {
      "nvim-treesitter/nvim-treesitter", -- Parse the Markdown structure.
      "nvim-tree/nvim-web-devicons",     -- Supply the icons for headings and code blocks.
    },
    opts = {},
    keys = {
      { "<leader>tm", "<cmd>RenderMarkdown toggle<cr>", ft = "markdown", desc = "Toggle Markdown rendering" },
    },
  },

  -- Show the available keybindings when you pause partway through a key sequence.
  -- November 2026: No commits since October 2025; watch for maintenance updates.
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- Supply icons for mapping hints.
    opts = {
      delay = 1000,                                   -- Wait one second before showing hints so they do not interrupt familiar key sequences.
    },
  },

  -- Draw vertical guides to make nested indentation easier to follow.
  {
    "lukas-reineke/indent-blankline.nvim",
    event = { "BufReadPost", "BufNewFile" },
    main = "ibl", -- Tell Lazy to call ibl.setup() instead of guessing from the repository name.
    opts = {
      indent = { char = "│" },
    },
  },
}
