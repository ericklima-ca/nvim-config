local patched = false

local function patch_explorer_tree_sort()
  if patched then
    return
  end
  patched = true

  local Tree = getmetatable(require("snacks.explorer.tree"))
  function Tree:walk(node, fn, opts)
    local abort = fn(node)
    if abort ~= nil then
      return abort
    end
    local children = vim.tbl_values(node.children)
    table.sort(children, function(a, b)
      if a.dir ~= b.dir then
        return a.dir == true
      end
      local an, bn = a.name:lower(), b.name:lower()
      if an ~= bn then
        return an < bn
      end
      return a.name < b.name
    end)
    for c, child in ipairs(children) do
      child.last = c == #children
      if child.dir and (child.open or (opts and opts.all)) then
        abort = self:walk(child, fn, opts)
      else
        abort = fn(child)
      end
      if abort then
        return true
      end
    end
    return false
  end
end

return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true,
            ignored = true,
            sort = function(a, b)
              local as, bs = a.sort or "", b.sort or ""
              local al, bl = as:lower(), bs:lower()
              if al ~= bl then
                return al < bl
              end
              return as < bs
            end,
            config = function(explorer_opts)
              patch_explorer_tree_sort()
              return require("snacks.picker.source.explorer").setup(explorer_opts)
            end,
          },
        },
      },
      image = {},
    },
  },
}
