return {
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory" },
    opts = {
      diff_binaries = false,
      enhanced_diff_hl = true, -- Great for your Data Science/Code reviews
      hooks = {
        diff_buf_read = function(bufnr)
          -- Custom options for diff buffers
          vim.opt_local.wrap = false
          vim.opt_local.colorcolumn = ""
        end,
      },
    },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diffview Open" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %", desc = "Diffview File History" },
    },
  },
}
