return {
  -- Treesitter parser for SQL
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "sql" })
    end,
  },

  -- qaero.nvim: minimalist floating SQL Studio & PostgreSQL toolkit (Lua + Go engine)
  {
    "ericklima-ca/qaero.nvim",
    build = ":QaeroBuild",
    ft = { "sql" },
    cmd = {
      "Qaero",
      "QaeroDashboard",
      "QaeroActions",
      "QaeroLayout",
      "QaeroPin",
      "QaeroCompare",
      "QaeroInspect",
      "QaeroMaximize",
      "QaeroZoom",
      "QaeroSidebar",
      "QaeroOpenFile",
      "QaeroTabNew",
      "QaeroTabClose",
      "QaeroTabRename",
      "QaeroTabNext",
      "QaeroTabPrev",
      "QaeroTabStar",
      "QaeroMenu",
      "QaeroHelp",
      "QaeroConnections",
      "QaeroConnect",
      "QaeroDisconnect",
      "QaeroTestConnection",
      "QaeroAddConnection",
      "QaeroEditConnection",
      "QaeroDeleteConnection",
      "QaeroTrustProject",
      "QaeroQuery",
      "QaeroQueryAll",
      "QaeroScratch",
      "QaeroExplorer",
      "QaeroFindTable",
      "QaeroResults",
      "QaeroHistory",
      "QaeroExport",
      "QaeroExplain",
      "QaeroCancel",
      "QaeroBuild",
    },
    opts = {
      -- Register connections interactively via <leader>dA, pressing `a` in Sidebar,
      -- or `:QaeroConnect postgres://...`. Saved profiles live in ~/.local/share/qaero/connections.json.
      connections = {},
      ui = {
        icons = "nerd",
        studio = {
          mode = "float",
          width = 0.90,
          height = 0.88,
          backdrop = true,
          backdrop_blend = 35,
          sidebar_width = 32,
          editor_ratio = 0.46,
          drawer_ratio = 0.34,
          sticky_header = true,
          persist_tabs = true,
        },
        keymaps = false, -- keymaps are managed below by lazy.nvim
      },
      results = {
        batch_size = 100,
        max_rows = 10000,
        max_cell_width = 48,
        show_types = false,
      },
      query = {
        timeout_ms = 30000,
        confirm_mutations = true,
      },
      history = {
        enabled = true,
        max_entries = 1000,
        retain_days = 30,
        store_parameters = false,
      },
    },
    keys = {
      { "<M-d>", "<cmd>Qaero<cr>", desc = "Toggle / Minimize Qaero Floating Studio" },
      { "<leader>d", "", desc = "+Database", mode = { "n", "v" } },
      { "<leader>dd", "<cmd>Qaero<cr>", desc = "Toggle / Minimize Qaero Studio" },
      { "<leader>dz", "<cmd>QaeroMaximize<cr>", desc = "Maximize / Restore Qaero Studio" },
      { "<leader>dZ", "<cmd>QaeroZoom<cr>", desc = "Zoom Active Qaero Pane" },
      { "<leader>df", "<cmd>QaeroOpenFile<cr>", desc = "Open current SQL file in Studio tab" },
      { "<leader>dm", "<cmd>QaeroMenu<cr>", desc = "Qaero command menu & help" },
      { "<leader>d?", "<cmd>QaeroHelp<cr>", desc = "Qaero help & actions" },
      { "<leader>dC", "<cmd>QaeroConnections<cr>", desc = "Connections Manager dashboard" },
      { "<leader>dc", "<cmd>QaeroConnect<cr>", desc = "Connect database profile" },
      { "<leader>dA", "<cmd>QaeroAddConnection<cr>", desc = "Add new database connection" },
      { "<leader>dE", "<cmd>QaeroEditConnection<cr>", desc = "Edit database connection" },
      { "<leader>dX", "<cmd>QaeroDeleteConnection<cr>", desc = "Delete saved connection" },
      { "<leader>dD", "<cmd>QaeroDisconnect<cr>", desc = "Disconnect database profile" },
      { "<leader>dT", "<cmd>QaeroTestConnection<cr>", desc = "Test database connection" },
      { "<leader>dq", "<cmd>QaeroQuery<cr>", desc = "Run SQL statement", mode = "n" },
      { "<leader>dq", ":QaeroQuery<cr>", desc = "Run selected SQL", mode = "v" },
      { "<leader>da", "<cmd>QaeroQueryAll<cr>", desc = "Run entire SQL buffer" },
      { "<leader>dn", "<cmd>QaeroTabNew<cr>", desc = "New SQL query tab" },
      { "<leader>d]", "<cmd>QaeroTabNext<cr>", desc = "Next SQL query tab" },
      { "<leader>d[", "<cmd>QaeroTabPrev<cr>", desc = "Previous SQL query tab" },
      { "<leader>dW", "<cmd>QaeroTabClose<cr>", desc = "Close SQL query tab" },
      { "<leader>dR", "<cmd>QaeroTabRename<cr>", desc = "Rename SQL query tab" },
      { "<leader>dS", "<cmd>QaeroTabStar<cr>", desc = "Star / Save query tab" },
      { "<leader>ds", "<cmd>QaeroExplorer<cr>", desc = "Toggle sidebar (Catalog/History/Saved)" },
      { "<leader>dt", "<cmd>QaeroFindTable<cr>", desc = "Find table" },
      { "<leader>dr", "<cmd>QaeroResults<cr>", desc = "Focus results / output pane" },
      { "<leader>dh", "<cmd>QaeroHistory<cr>", desc = "Search query history" },
      { "<leader>de", "<cmd>QaeroExport<cr>", desc = "Export query results" },
      { "<leader>dp", "<cmd>QaeroExplain<cr>", desc = "Explain query", mode = "n" },
      { "<leader>dp", ":QaeroExplain<cr>", desc = "Explain selected SQL", mode = "v" },
      { "<leader>dP", "<cmd>QaeroExplain!<cr>", desc = "Explain Analyze query", mode = "n" },
      { "<leader>dx", "<cmd>QaeroCancel<cr>", desc = "Cancel active query/export" },
    },
  },

  -- Optional schema-aware SQL completion via nvim-cmp (activates only in bound Qaero SQL buffers)
  {
    "hrsh7th/nvim-cmp",
    optional = true,
    opts = function(_, opts)
      opts.sources = opts.sources or {}
      table.insert(opts.sources, 1, { name = "qaero", priority = 900 })
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "sql",
        once = true,
        callback = function()
          pcall(function()
            require("qaero.integrations.cmp").register()
          end)
        end,
      })
    end,
  },

  -- Show active Qaero DB context (or minimized background query spinner) in lualine
  {
    "nvim-lualine/lualine.nvim",
    optional = true,
    opts = function(_, opts)
      opts.sections = opts.sections or {}
      opts.sections.lualine_x = opts.sections.lualine_x or {}
      table.insert(opts.sections.lualine_x, 1, {
        function()
          return require("qaero").statusline()
        end,
        cond = function()
          return package.loaded["qaero"] ~= nil and require("qaero").statusline() ~= ""
        end,
        color = function()
          local s = require("qaero").statusline()
          if s:find("%[PRODUCTION%]") then
            return { fg = Snacks.util.color("DiagnosticError") }
          end
          return { fg = Snacks.util.color("DiagnosticInfo") }
        end,
      })
    end,
  },
}
