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
}
