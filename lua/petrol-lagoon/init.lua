local M = {}

---Configure the theme. Safe to call multiple times (e.g. from lazy.nvim's
---`opts`) -- each call merges on top of the previous options.
---@param options PetrolLagoonConfig?
function M.setup(options)
  require("petrol-lagoon.config").extend(options)
end

---Apply the colorscheme to the running Neovim instance.
function M.load()
  require("petrol-lagoon.util").load()
end

---Equivalent to `:colorscheme petrol-lagoon`.
function M.colorscheme()
  vim.cmd("colorscheme petrol-lagoon")
end

return M
