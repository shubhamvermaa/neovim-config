return {
  -- Add oscura-vscode colorscheme plugin
  {
    "rjmacarthy/oscura-vscode.nvim",
    lazy = false,
    priority = 1000,
  },

  -- Configure LazyVim to set the colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "oscura-vscode",
    },
  },
}
