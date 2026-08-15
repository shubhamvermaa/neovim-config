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
            should_show_items = function(ctx)
              local line = ctx.line or vim.api.nvim_get_current_line()
              local col = ctx.cursor and ctx.cursor[2] or vim.api.nvim_win_get_cursor(0)[2]
              local prefix = line:sub(1, col)
              -- Only show snippets when at the beginning of a line (no preceding spaces, tabs, or characters)
              return not prefix:match("%s") and (ctx.bounds == nil or ctx.bounds.start_col <= 1)
            end,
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
