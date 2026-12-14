vim.filetype.add({
  extension = {
    http = "http",
    rest = "http",
  },
})

return {
  -- Ensure Kulala is completely disabled
  { "mistweaverco/kulala.nvim", enabled = false },

  -- Treesitter parser for HTTP
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "http" })
    end,
  },

  -- nuntio.nvim: pure-Lua, fast, open HTTP client
  {
    "ericklima-ca/nuntio.nvim",
    ft = { "http", "rest" },
    cmd = { "Nuntio", "NuntioFormat" },
    opts = {
      default_env = "dev",
      ui = {
        preset = "minimal",
        icons = "emoji",
        picker = "auto", -- integrates with snacks, telescope, fzf-lua, or dual-pane builtin
        find_scope = "buffer",
      },
    },
    keys = {
      { "<leader>R", "", desc = "+Rest", mode = { "n", "v" } },
      { "<leader>Rs", "<cmd>Nuntio run<cr>", desc = "Send request", ft = { "http", "rest" }, mode = { "n", "v" } },
      { "<leader>Ra", "<cmd>Nuntio run_all<cr>", desc = "Send all requests", ft = { "http", "rest" } },
      { "<leader>Rr", "<cmd>Nuntio replay<cr>", desc = "Replay last request" },
      { "<leader>Ri", "<cmd>Nuntio inspect<cr>", desc = "Inspect request", ft = { "http", "rest" } },
      { "<leader>Rc", "<cmd>Nuntio curl<cr>", desc = "Copy as cURL", ft = { "http", "rest" } },
      { "<leader>RC", "<cmd>Nuntio from_curl<cr>", desc = "Paste from cURL", ft = { "http", "rest" } },
      { "<leader>Re", "<cmd>Nuntio env<cr>", desc = "Select environment", ft = { "http", "rest" } },
      { "<leader>Rf", "<cmd>Nuntio find<cr>", desc = "Find / Browse requests", ft = { "http", "rest" } },
      { "<leader>RF", "<cmd>Nuntio format<cr>", desc = "Format HTTP document", ft = { "http", "rest" } },
      { "<leader>Rb", "<cmd>Nuntio scratchpad<cr>", desc = "Open scratchpad" },
      { "<leader>Rn", "<cmd>Nuntio next<cr>", desc = "Jump to next request", ft = { "http", "rest" } },
      { "<leader>Rp", "<cmd>Nuntio prev<cr>", desc = "Jump to previous request", ft = { "http", "rest" } },
      { "<leader>Rq", "<cmd>Nuntio close<cr>", desc = "Close response window" },
      { "<leader>Rt", "<cmd>Nuntio toggle<cr>", desc = "Toggle response window" },
      { "<leader>Rv", "<cmd>Nuntio response<cr>", desc = "View request response", ft = { "http", "rest" } },
      { "<leader>Rl", "<cmd>Nuntio last<cr>", desc = "View latest response" },
      { "<leader>Rw", "<cmd>Nuntio focus<cr>", desc = "Focus response window" },
      { "<leader>R?", "<cmd>Nuntio help<cr>", desc = "Nuntio contextual help" },
      { "<leader>Rj", "<cmd>Nuntio cookies<cr>", desc = "Inspect cookie jar", ft = { "http", "rest" } },
      { "<leader>Rh", "<cmd>Nuntio history<cr>", desc = "Response history" },
      { "<leader>Rd", "<cmd>Nuntio diff<cr>", desc = "Diff previous response" },
      { "<leader>RH", "<cmd>Nuntio clear_history<cr>", desc = "Clear response history" },
    },
  },
}
