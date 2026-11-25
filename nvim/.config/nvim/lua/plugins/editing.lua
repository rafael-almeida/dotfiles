return {
  -- Match the file's existing tabs or spaces and indent width instead of always using our defaults.
  -- For new or empty files, nearby files help determine the project's indentation style.
  -- November 2026: No commits since September 2024; watch for maintenance updates.
  {
    "tpope/vim-sleuth",
    event = { "BufReadPre", "BufNewFile" },
  },

  -- Use external language-specific formatters straight from Neovim.
  -- Those tools must be installed separately.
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
}
