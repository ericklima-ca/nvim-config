return {
  -- specio.nvim: local-first data exploration and visualization workspace (Lua + Rust engine)
  {
    "ericklima-ca/specio.nvim",
    version = "*",
    build = ":Specio install",
    ft = { "csv", "tsv", "json", "jsonl", "ndjson", "log" },
    cmd = { "Specio" },
    opts = {
      ui = {
        layout = "tab",
        icons = true,
        show_help = true,
        show_status = true,
        border = "rounded",
      },
      table = {
        row_numbers = true,
        freeze_header = true,
        min_column_width = 6,
        max_column_width = 40,
        overscan = 20,
      },
      tree = {
        initial_depth = 1,
        show_types = true,
        show_counts = true,
      },
      workbook = {
        initial_view = "spreadsheet",
        show_formula_bar = true,
      },
      logs = {
        follow = false,
        auto_detect = true,
        max_cached_events = 10000,
      },
    },
    keys = {
      { "<leader>D", "", desc = "+Data (Specio)" },
      { "<leader>Ds", "<cmd>Specio<cr>", desc = "Inspect current file/buffer" },
      { "<leader>Do", "<cmd>Specio open<cr>", desc = "Open file in Specio" },
      { "<leader>Dg", "<cmd>Specio goto<cr>", desc = "Jump to row / cell / line" },
      { "<leader>Dt", "<cmd>Specio table<cr>", desc = "Switch to Table view" },
      { "<leader>DT", "<cmd>Specio tree<cr>", desc = "Switch to Tree view" },
      { "<leader>Dw", "<cmd>Specio workbook<cr>", desc = "Switch to Workbook view" },
      { "<leader>De", "<cmd>Specio events<cr>", desc = "Switch to Event Stream view" },
      { "<leader>Dr", "<cmd>Specio raw<cr>", desc = "Switch to Raw view" },
      { "<leader>DR", "<cmd>Specio refresh<cr>", desc = "Refresh Specio source" },
      { "<leader>Dq", "<cmd>Specio close<cr>", desc = "Close Specio workspace" },
    },
  },
}
