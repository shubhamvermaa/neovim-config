return {
  {
    "shubhamvermaa/competitest.nvim",
    dir = vim.fn.expand("~/Documents/competitest.nvim"),
    dependencies = { "muniftanjim/nui.nvim" },
    cmd = { "CompetiTest" },
    keys = {
      { "<leader>tr", "<cmd>CompetiTest run<cr>", desc = "Run Test Cases" },
      { "<leader>tc", "<cmd>CompetiTest receive contest<cr>", desc = "Receive Contest Testcases" },
      { "<leader>tp", "<cmd>CompetiTest receive problem<cr>", desc = "Receive Problem Testcases" },
      { "<leader>ta", "<cmd>CompetiTest add_testcase<cr>", desc = "Add Test Case" },
      { "<leader>te", "<cmd>CompetiTest edit_testcase<cr>", desc = "Edit Test Case" },
      { "<leader>td", "<cmd>CompetiTest delete_testcase<cr>", desc = "Delete Test Case" },
      { "<leader>tu", "<cmd>CompetiTest show_ui<cr>", desc = "Show Test UI" },
      { "<leader>tb", "<cmd>CompetiTest toggle_ui<cr>", desc = "Toggle CompetiTest Panel" },
      { "<leader>ts", "<cmd>CompetiTest submit<cr>", desc = "Submit Solution via CPH Submit" },
    },
    opts = {
      save_current_file = true,
      local_config_file_name = ".competitest.json",
      floating_border = "rounded",
      floating_border_highlight = "FloatBorder",
      runner_ui = {
        interface = "split",
        viewer = {
          open_when_compilation_fails = true,
          width = 0.85,
          height = 0.85,
        },
      },
      split_ui = {
        position = "right",
        relative_to_editor = true,
        total_width = 0.35,
        vertical_layout = {
          { 1, "tc" },
          { 1, "si" },
          { 2, {
            { 1, "so" },
            { 1, "eo" },
          } },
          { 1, "se" },
        },
      },
      picker_ui = {
        width = 0.6,
        height = 0.6,
        mappings = {
          focus_next = { "j", "<down>" },
          focus_prev = { "k", "<up>" },
          close = { "<esc>", "q" },
          submit = { "<cr>" },
        },
      },
      editor_ui = {
        popup_ui = {
          width = 0.8,
          height = 0.8,
        },
        normal_mode_mappings = {
          switch_window = { "<C-h>", "<C-l>", "<C-i>" },
          save_and_close = "<leader>s",
          cancel = "q",
        },
      },
      testcases_directory = ".testcases",
      compile_directory = ".",
      compile_command = {
        cpp = { exec = "g++", args = { "-std=c++20", "-O0", "-pipe", "-I.", "-B/home/shubham/.local/bin", "$(FNAME)", "-o", "$(FNOEXT)" } },
      },
      run_command = {
        cpp = { exec = "./$(FNOEXT)" },
      },
      template_file = {
        cpp = "/home/shubham/.config/nvim/templates/template.cpp",
      },
      received_files_extension = "cpp",
      received_problems_path = function(task, file_extension)
        local name = task.name:gsub("[%(%)]", ""):gsub("[%s%.%-%/\\]+", "_"):gsub("_+", "_"):gsub("^_+", ""):gsub("_+$", "")
        return string.format("%s/%s.%s", vim.fn.getcwd(), name, file_extension)
      end,
      received_problems_prompt_path = false,
      received_contests_directory = "$(CWD)",
      received_contests_problems_path = function(task, file_extension)
        local name = task.name:gsub("[%(%)]", ""):gsub("[%s%.%-%/\\]+", "_"):gsub("_+", "_"):gsub("^_+", ""):gsub("_+$", "")
        return string.format("%s.%s", name, file_extension)
      end,
      received_contests_prompt_directory = false,
      received_contests_prompt_path = false,
      companion_port = 27121,
      receive_print_message = true,
      evaluate_template_modifiers = true,
      date_format = "%c",
    },
  },
}
