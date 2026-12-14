return {
  {
    "LazyVim/LazyVim",
    opts = function()
      vim.filetype.add({ extension = { ordo = "ordo" } })
      if vim.fn.executable("ordo") ~= 1 then
        return
      end

      vim.lsp.config("ordo", {
        cmd = { "ordo", "lang", "lsp" },
        filetypes = { "ordo", "json", "yaml", "csv" },
        root_markers = { "ordoproject.yaml", ".git" },
        workspace_required = false,
        on_attach = function(_, bufnr)
          if vim.lsp.codelens.enable then
            vim.lsp.codelens.enable(true, { bufnr = bufnr })
          else
            vim.lsp.codelens.refresh({ bufnr = bufnr })
          end
        end,
      })
      vim.lsp.enable("ordo")
    end,
  },
}
