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

-- Preserve indentation when switching between Insert/Normal mode and on newlines
local preserve_indent_group = vim.api.nvim_create_augroup("PreserveIndentOnNormalMode", { clear = true })
local whitespace_lines = {}

local function indent_to_string(indent_len)
  if not vim.bo.expandtab then
    local tabstop = vim.bo.tabstop > 0 and vim.bo.tabstop or 8
    local num_tabs = math.floor(indent_len / tabstop)
    local num_spaces = indent_len % tabstop
    return string.rep("\t", num_tabs) .. string.rep(" ", num_spaces)
  else
    return string.rep(" ", indent_len)
  end
end

local function get_line_indent(lnum)
  lnum = lnum or vim.api.nvim_win_get_cursor(0)[1]

  local has_ts, ts_indent = pcall(function()
    return require("nvim-treesitter.indent").get_indent(lnum)
  end)
  if has_ts and type(ts_indent) == "number" and ts_indent >= 0 then
    return ts_indent
  end

  local indentexpr = vim.bo.indentexpr
  if indentexpr and indentexpr ~= "" then
    local ok, res = pcall(function()
      vim.v.lnum = lnum
      return vim.api.nvim_eval(indentexpr)
    end)
    if ok and type(res) == "number" and res >= 0 then
      return res
    end
  end

  if vim.bo.cindent then
    local indent = vim.fn.cindent(lnum)
    if type(indent) == "number" and indent >= 0 then
      return indent
    end
  end

  local prev_lnum = vim.fn.prevnonblank(lnum - 1)
  if prev_lnum > 0 then
    return vim.fn.indent(prev_lnum)
  end

  return 0
end

local function check_and_restore_whitespace()
  for lnum, stored_line in pairs(whitespace_lines) do
    local total_lines = vim.api.nvim_buf_line_count(0)
    if lnum <= total_lines then
      local current_content = vim.api.nvim_buf_get_lines(0, lnum - 1, lnum, false)[1]
      if current_content == "" then
        vim.api.nvim_buf_set_lines(0, lnum - 1, lnum, false, { stored_line })
      end
    end
  end
end

-- Record and restore whitespace lines during Insert mode movements/edits
vim.api.nvim_create_autocmd({ "CursorMovedI", "InsertEnter", "TextChangedI" }, {
  group = preserve_indent_group,
  callback = function()
    local cursor = vim.api.nvim_win_get_cursor(0)
    local lnum = cursor[1]
    local line = vim.api.nvim_get_current_line()

    check_and_restore_whitespace()

    if line:match("^%s+$") then
      whitespace_lines[lnum] = line
    else
      whitespace_lines[lnum] = nil
    end
  end,
})

-- Restore whitespace lines on leaving insert mode
vim.api.nvim_create_autocmd("InsertLeave", {
  group = preserve_indent_group,
  callback = function()
    check_and_restore_whitespace()
    whitespace_lines = {}

    local lnum = vim.api.nvim_win_get_cursor(0)[1]
    local line = vim.api.nvim_get_current_line()
    if line == "" or line:match("^%s+$") then
      local indent = get_line_indent(lnum)
      if indent > 0 then
        local indent_str = indent_to_string(indent)
        vim.api.nvim_set_current_line(indent_str)
        local target_col = math.max(0, #indent_str - 1)
        vim.api.nvim_win_set_cursor(0, { lnum, target_col })
      end
    end
  end,
})

-- Position cursor at end of indentation when entering insert mode
vim.api.nvim_create_autocmd("InsertEnter", {
  group = preserve_indent_group,
  callback = function()
    local line = vim.api.nvim_get_current_line()
    local lnum = vim.api.nvim_win_get_cursor(0)[1]

    if line == "" then
      local indent = get_line_indent(lnum)
      if indent > 0 then
        local indent_str = indent_to_string(indent)
        vim.api.nvim_set_current_line(indent_str)
        vim.schedule(function()
          if vim.api.nvim_buf_is_valid(0) and vim.api.nvim_get_mode().mode:sub(1, 1) == "i" then
            vim.api.nvim_win_set_cursor(0, { lnum, #indent_str })
          end
        end)
      end
    elseif line:match("^%s+$") then
      vim.schedule(function()
        if vim.api.nvim_buf_is_valid(0) and vim.api.nvim_get_mode().mode:sub(1, 1) == "i" then
          vim.api.nvim_win_set_cursor(0, { lnum, #line })
        end
      end)
    end
  end,
})

-- Permanently disable auto-inserting comment leader on newline (<Enter> or o/O)
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("DisableAutoComment", { clear = true }),
  pattern = "*",
  callback = function()
    vim.opt_local.formatoptions:remove({ "c", "r", "o" })
  end,
})



