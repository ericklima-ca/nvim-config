return {
  {
    "lommix/godot.nvim",
    lazy = true,
    cmd = { "GodotDebug", "GodotBreakAtCursor", "GodotStep", "GodotQuit", "GodotContinue" },
    config = function()
      require("godot").setup({
        -- Path to your Godot executable
        bin = "godot",

        -- DAP configuration
        dap = {
          host = "127.0.0.1",
          port = 6006,
        },

        -- GUI settings for console (passed to nvim_open_win)
        gui = {
          console_config = {
            anchor = "SW",
            border = "double",
            col = 1,
            height = 10,
            relative = "editor",
            row = 99999,
            style = "minimal",
            width = 99999,
          },
        },

        -- Expose user commands automatically (optional)
        expose_commands = true,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, { "gdscript", "godot_resource", "gdshader" })
      end
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gdscript = {
          cmd = vim.fn.has("win32") == 1 and { "ncat", "127.0.0.1", "6005" } or { "nc", "127.0.0.1", "6005" },
        },
      },
    },
  },
}
