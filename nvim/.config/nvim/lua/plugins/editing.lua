return {
  -- Match the file's existing tabs or spaces and indent width instead of always using our defaults.
  -- For new or empty files, nearby files help determine the project's indentation style.
  -- November 2026: No commits since September 2024; watch for maintenance updates.
  {
    "tpope/vim-sleuth",
    event = { "BufReadPre", "BufNewFile" },
  },

  -- Use external language-specific formatters straight from Neovim.
  -- Mason installs the formatter executables.
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        desc = "Format buffer",
      },
    },
    opts = {
      format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_organize_imports", "ruff_format" }, -- Sort imports first so formatting also covers the import edits.
        go = { "goimports" },                                -- Also applies gofmt, so a separate formatting step is unnecessary.
        -- Run shfmt directly so shell formatting does not depend on bashls.
        sh = { "shfmt" },
        bash = { "shfmt" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
        markdown = { "prettier" },
      },
    },
  },

  -- Auto-close brackets and quotes.
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },

  -- Auto-close HTML tags.
  {
    "windwp/nvim-ts-autotag",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    -- Load before FileType so tag editing attaches to the first opened buffer too.
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },

  -- Change the quotes, brackets, or tags around text, such as replacing "hello" with 'hello'.
  -- November 2026: No commits since October 2022; watch for maintenance updates.
  {
    "tpope/vim-surround",
    event = { "BufReadPre", "BufNewFile" },
  },

  -- Browse undo history.
  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
    keys = {
      { "<leader>u", "<cmd>UndotreeToggle<cr>", desc = "Toggle undo history" },
    },
    init = function()
      vim.g.undotree_WindowLayout = 4 -- Tree on the right, full-width diff below.
      vim.g.undotree_SetFocusWhenToggle = 1
    end,
  },

  -- Expand code onto multiple lines or join it back into one line with a single action.
  {
    "Wansmer/treesj",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    cmd = { "TSJToggle", "TSJSplit", "TSJJoin" },
    opts = {
      -- Allow joins longer than the default 120 characters when joining a block.
      max_join_length = 9999,
    },
    keys = {
      {
        "<leader>m",
        "<cmd>TSJToggle<cr>",
        desc = "Split/join code block",
      },
      {
        "<leader>M",
        function()
          require("treesj").toggle({
            split = {
              recursive = true,
            },
          })
        end,
        desc = "Split/join code block recursively",
      },
    },
  },
}
