-- Apply custom token colors matching VSCode configuration
local token_colors = require("config.token_colors")
token_colors.setup()

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("CustomTokenColors", { clear = true }),
  pattern = "*",
  callback = function()
    token_colors.setup()
  end,
})
