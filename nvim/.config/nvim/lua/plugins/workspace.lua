return {
  -- Save each project's open buffers and window layout, then restore them when returning to it.
  {
    "rmagatti/auto-session",
    branch = "main", -- Snacks integration is newer than the latest release; the lockfile pins this revision.
    lazy = false, -- Upstream requires startup setup for automatic session restoration.
    dependencies = { "folke/snacks.nvim" }, -- Use the existing picker to browse saved sessions.
    opts = {
      -- Avoid creating sessions for general directories outside a project.
      suppressed_dirs = { "~/", "~/Downloads", "~/Projects", "/" },
      session_lens = {
        picker = "snacks",
        load_on_setup = false, -- Startup picker registration is only needed for Telescope.
      },
    },
    keys = {
      { "<leader>qs", "<cmd>AutoSession save<cr>", desc = "Save project session" },
      { "<leader>qr", "<cmd>AutoSession restore<cr>", desc = "Restore project session" },
      { "<leader>qf", "<cmd>AutoSession search<cr>", desc = "Find saved sessions" },
    },
  },
}
