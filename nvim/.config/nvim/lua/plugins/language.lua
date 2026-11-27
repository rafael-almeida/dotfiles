return {
  -- Install and manage language servers, formatters, and other development tools from Neovim.
  {
    "mason-org/mason.nvim",
    -- Tool installation must also work before opening a file loads the LSP dependencies.
    cmd = {
      "Mason",
      "MasonInstall",
      "MasonUninstall",
      "MasonUninstallAll",
      "MasonUpdate",
      "MasonLog",
    },
    opts = {
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
    init = function()
      -- Mason opens its window during installation, so wait for the editor UI.
      vim.api.nvim_create_autocmd("UIEnter", {
        once = true,
        callback = function()
          local packages = {
            "bash-language-server",
            "basedpyright",
            "biome",
            "clangd",
            "gopls",
            "json-lsp",
            "lua-language-server",
            "ruff",
            "rumdl",
            "tailwindcss-language-server",
            "typescript-language-server",
            "yaml-language-server",
            "goimports",
            "prettier",
            "shellcheck", -- Provide lint diagnostics to the Bash language server.
            "shfmt",
            "stylua",
          }
          local registry = require("mason-registry")
          local missing = vim.tbl_filter(function(package)
            return not registry.is_installed(package)
          end, packages)

          if #missing > 0 then
            vim.cmd.MasonInstall({ args = missing })
          end
        end,
      })
    end,
  },

  -- Suggest completions as you type, using language servers, file paths, and reusable code snippets.
  {
    "saghen/blink.cmp",
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = { "rafamadriz/friendly-snippets" }, -- Supply ready-made snippets for common languages.
    version = "1.*",
    opts = {
      -- Use Tab to accept completions and move through snippet placeholders.
      keymap = { preset = "super-tab" },

      sources = {
        default = { "lsp", "path", "snippets" },
      },

      -- Avoid downloading or compiling an additional native binary.
      fuzzy = { implementation = "lua" },
    },
  },

  -- Connect language servers to provide diagnostics, code navigation, hover information, and code actions.
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim", -- Make Mason-installed server executables discoverable.
      "saghen/blink.cmp",     -- Load before the server capability handshake.
      "folke/snacks.nvim",    -- Provide the pickers used by the LSP navigation mappings.
    },
    config = function()
      -- Advertise Blink's features to all servers so they can return snippet completions.
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      local servers = {
        lua_ls = {},
        basedpyright = {
          settings = {
            basedpyright = {
              disableOrganizeImports = true, -- Let Ruff handle imports without competing code actions.
              analysis = {
                typeCheckingMode = "standard",
              },
            },
          },
        },
        ruff = {},
        gopls = {},
        clangd = {},
        jsonls = {},
        yamlls = {},
        ts_ls = {},
        biome = {},
        tailwindcss = {
          filetypes = vim.tbl_filter(function(filetype)
            return filetype ~= "markdown"
          end, vim.lsp.config.tailwindcss.filetypes),
        },
        bashls = {},
        rumdl = {}, -- Lint Markdown and provide link completion, navigation, and heading symbols.
      }

      for server, config in pairs(servers) do
        vim.lsp.config(server, config)
        vim.lsp.enable(server)
      end

      -- Define these mappings only in buffers where a language server has attached.
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp_attach", { clear = true }),
        callback = function(args)
          local buf = args.buf

          local client = vim.lsp.get_client_by_id(args.data.client_id)

          if client and client.name == "ruff" then
            -- Avoid competing hover responses; Basedpyright supplies Python type information.
            client.server_capabilities.hoverProvider = false
          end

          vim.keymap.set("n", "gd", function()
            Snacks.picker.lsp_definitions()
          end, { buffer = buf, desc = "Go to definition" })
          vim.keymap.set("n", "grr", function()
            Snacks.picker.lsp_references()
          end, { buffer = buf, desc = "Find references" })
          vim.keymap.set("n", "gI", function()
            Snacks.picker.lsp_implementations()
          end, { buffer = buf, desc = "Find implementations" })
          vim.keymap.set(
            "n",
            "<leader>e",
            vim.diagnostic.open_float,
            { buffer = buf, desc = "Show diagnostics" }
          )
        end,
      })
    end,
  },

  -- Keep diagnostics, references, symbols, and quickfix results visible in a separate window.
  -- November 2026: No commits since October 2025; watch for maintenance updates.
  {
    "folke/trouble.nvim",
    branch = "main",                                  -- The latest release lacks Neovim 0.12 highlighting fixes; the lockfile pins this revision.
    cmd = "Trouble",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- Show file type icons in result lists.
    opts = {},
    keys = {
      {
        "<leader>xx",
        "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
        desc = "Toggle buffer diagnostics",
      },
      { "<leader>XX", "<cmd>Trouble diagnostics toggle<cr>", desc = "Toggle project diagnostics" },
      {
        "<leader>xr",
        "<cmd>Trouble lsp_references toggle focus=true<cr>",
        desc = "Toggle reference list",
      },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>",      desc = "Toggle quickfix list" },
      {
        "<leader>cs",
        "<cmd>Trouble symbols toggle focus=false<cr>",
        desc = "Toggle document symbols",
      },
    },
  },

  -- Install parsers and use them to highlight code and provide syntax information for other editing tools.
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",     -- Neovim 0.12 API; master is the frozen 0.11 implementation.
    lazy = false,        -- Upstream requires startup loading; lazy-loading is unsupported.
    build = ":TSUpdate", -- Keep installed parsers compatible with the plugin's queries.
    config = function()
      local treesitter = require("nvim-treesitter")
      local install_dir = vim.fn.stdpath("data") .. "/site"
      -- Make the parser directory visible during the same launch that creates it.
      vim.fn.mkdir(install_dir, "p")
      treesitter.setup({ install_dir = install_dir })

      local filetypes = {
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
      }

      -- Install missing parsers when opening the editor, so headless commands can finish on their own.
      vim.api.nvim_create_autocmd("UIEnter", {
        once = true,
        callback = function()
          local bundled_parsers = { c = true, lua = true, markdown = true }
          local parsers = vim.list.unique(vim.tbl_map(vim.treesitter.language.get_lang, filetypes))
          treesitter.install(vim.tbl_filter(function(parser)
            return not bundled_parsers[parser]
          end, parsers))
        end,
      })

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("treesitter_highlight", { clear = true }),
        pattern = filetypes,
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
