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

-- Enable two-finger horizontal trackpad/mouse scrolling across Normal, Visual, Insert, and Terminal modes
local function scroll_horizontal(direction)
  return function()
    local mousepos = vim.fn.getmousepos()
    local winid = (mousepos and mousepos.winid > 0) and mousepos.winid or vim.api.nvim_get_current_win()
    if winid and vim.api.nvim_win_is_valid(winid) then
      vim.api.nvim_win_call(winid, function()
        if not vim.wo.wrap then
          local step = 5
          local cmd = (direction == "right") and (step .. "zl") or (step .. "zh")
          vim.cmd("normal! " .. cmd)
        end
      end)
    end
  end
end

for _, mode in ipairs({ "n", "v", "i", "t" }) do
  vim.keymap.set(mode, "<ScrollWheelLeft>", scroll_horizontal("left"), { desc = "Scroll left", silent = true })
  vim.keymap.set(mode, "<ScrollWheelRight>", scroll_horizontal("right"), { desc = "Scroll right", silent = true })
  vim.keymap.set(mode, "<S-ScrollWheelUp>", scroll_horizontal("left"), { desc = "Scroll left", silent = true })
  vim.keymap.set(mode, "<S-ScrollWheelDown>", scroll_horizontal("right"), { desc = "Scroll right", silent = true })
  vim.keymap.set(mode, "<A-ScrollWheelUp>", scroll_horizontal("left"), { desc = "Scroll left", silent = true })
  vim.keymap.set(mode, "<A-ScrollWheelDown>", scroll_horizontal("right"), { desc = "Scroll right", silent = true })
  vim.keymap.set(mode, "<M-ScrollWheelUp>", scroll_horizontal("left"), { desc = "Scroll left", silent = true })
  vim.keymap.set(mode, "<M-ScrollWheelDown>", scroll_horizontal("right"), { desc = "Scroll right", silent = true })
end
