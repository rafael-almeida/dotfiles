return {
  -- Highlight code based on its structure and provide syntax information for other editing tools.
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",     -- Neovim 0.12 API; master is the frozen 0.11 implementation.
    lazy = false,        -- Upstream requires startup loading; lazy-loading is unsupported.
    build = ":TSUpdate", -- Keep installed parsers compatible with the plugin's queries.
    config = function()
      -- See README.md for parser installation.
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("treesitter_highlight", { clear = true }),
        pattern = {
          "astro",
          "bash",
          "c",
          "css",
          "go",
          "gomod",
          "gosum",
          "gowork",
          "html",
          "javascript",
          "javascriptreact",
          "json",
          "lua",
          "markdown",
          "python",
          "sh",
          "svelte",
          "typescript",
          "typescriptreact",
          "vue",
          "yaml",
        },
        callback = function(args)
          -- A missing parser is expected; leave Vim syntax highlighting active.
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },

  -- Keep the opening lines of the current function or block visible while scrolling through its body.
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      max_lines = 2, -- Limit the pinned context to two lines to leave room for the file.
    },
  },
}
