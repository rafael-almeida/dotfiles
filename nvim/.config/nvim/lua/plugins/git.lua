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
    opts = {},
    keys = {
      { "<leader>gd", "<cmd>CodeDiff<cr>", desc = "Review Git changes" },
      { "<leader>gh", "<cmd>CodeDiff history %<cr>", desc = "View current file history" },
      { "<leader>gH", "<cmd>CodeDiff history<cr>", desc = "View repository history" },
    },
  },

  -- Annotate diffs or files with review comments and export the feedback as Markdown for a coding agent.
  {
    "georgeguimaraes/review.nvim",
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
