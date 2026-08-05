return {
  -- Configure blink.cmp (only show snippets from cpp.json, disable ghost text & other completion sources)
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        ghost_text = {
          enabled = false,
        },
      },
      sources = {
        default = { "snippets" },
        providers = {
          snippets = {
            opts = {
              friendly_snippets = false,
              search_paths = {
                vim.fn.stdpath("config") .. "/snippets",
              },
            },
          },
        },
      },
    },
  },
  -- Disable ghost text in nvim-cmp (in case it is used)
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      opts.experimental = opts.experimental or {}
      opts.experimental.ghost_text = false
    end,
  },
}
