-- Automatically indent on paste
local function paste_and_indent(paste_cmd)
  return function()
    local reg = vim.v.register
    local count = vim.v.count1
    local reg_content = vim.fn.getreg(reg)
    local regtype = vim.fn.getregtype(reg)
    local is_multiline = reg_content:find("\n") ~= nil or regtype == "V"

    if is_multiline then
      local target = paste_cmd == "P" and "[p" or "]p"
      vim.cmd('normal! "' .. reg .. count .. target)
    else
      vim.cmd('normal! "' .. reg .. count .. paste_cmd)
    end
  end
end

vim.keymap.set("n", "p", paste_and_indent("p"), { desc = "Paste and auto-indent", silent = true })
vim.keymap.set("n", "P", paste_and_indent("P"), { desc = "Paste before and auto-indent", silent = true })

-- Auto-indent on bracketed / clipboard paste (e.g. Ctrl+Shift+V or terminal/GUI paste)
local default_paste = vim.paste
vim.paste = (function(overridden)
  return function(lines, phase)
    local start_lnum = vim.api.nvim_win_get_cursor(0)[1]
    local res = overridden(lines, phase)
    if res and (phase == -1 or phase == 3) and #lines > 1 then
      vim.schedule(function()
        if vim.api.nvim_buf_is_valid(0) and vim.bo.modifiable then
          local end_lnum = vim.api.nvim_win_get_cursor(0)[1]
          local min_l = math.min(start_lnum, end_lnum)
          local max_l = math.max(start_lnum, end_lnum)
          if max_l > min_l then
            vim.cmd(string.format("silent! %d,%d=", min_l, max_l))
          end
        end
      end)
    end
    return res
  end
end)(vim.paste)

-- Enable two-finger horizontal trackpad/mouse scrolling across Normal, Visual, and Insert modes
local hor_step = 3
vim.keymap.set({ "n", "v", "i" }, "<ScrollWheelLeft>", "<Cmd>normal! " .. hor_step .. "zh<CR>", { desc = "Scroll left", silent = true })
vim.keymap.set({ "n", "v", "i" }, "<ScrollWheelRight>", "<Cmd>normal! " .. hor_step .. "zl<CR>", { desc = "Scroll right", silent = true })
vim.keymap.set({ "n", "v", "i" }, "<S-ScrollWheelUp>", "<Cmd>normal! " .. hor_step .. "zh<CR>", { desc = "Scroll left", silent = true })
vim.keymap.set({ "n", "v", "i" }, "<S-ScrollWheelDown>", "<Cmd>normal! " .. hor_step .. "zl<CR>", { desc = "Scroll right", silent = true })
