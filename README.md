# 💤 My LazyVim Configuration

A customized [LazyVim](https://github.com/LazyVim/LazyVim) setup tailored for C++ Competitive Programming.

---

## 🚀 Custom Features & Enhancements

### 🎨 Colorscheme
* Uses **`rjmacarthy/oscura-vscode.nvim`** for a sleek, VS Code-inspired dark interface.

### ⚙️ Editor Options
* **4-Space Indentation**: Configured `tabstop = 4`, `shiftwidth = 4`, `softtabstop = 4`, and `expandtab = true`.

### 💡 Auto-Completion (`blink.cmp`)
* **Disabled Shadow Writing**: Inline ghost text preview is disabled so suggestions only appear inside the popup menu.
* **Snippet-Focused Completion**: Completion sources are restricted exclusively to custom C++ snippets (`sources.default = { 'snippets' }`).
* **Disabled Default Snippets**: `friendly_snippets` is disabled to prevent cluttering suggestions.

### 📄 Custom C++ Snippets
* Bundled VS Code style C++ snippets stored natively in [`snippets/cpp.json`](./snippets/cpp.json).
* Includes competitive programming templates (Fast I/O, `DEV`/`dev` debugging macros, custom container printers `_print`, etc.).
* Trigger prefix example: `in` $\rightarrow$ `#include "bits/stdc++.h"` template.

---

## 🏆 Competitive Programming (`competitest.nvim`)

Integrated with the **Competitive Companion** browser extension for seamless test case downloading and running.

### Sanitized Filename Format
Automatically transforms incoming problem titles with spaces/dots into underscored filenames:
* `C. Ice and Fire` $\rightarrow$ **`C_Ice_and_Fire.cpp`**
* `C. Remove the Ends` $\rightarrow$ **`C_Remove_the_Ends.cpp`**
* Input/output test case files match: `C_Remove_the_Ends_input1.txt`

### CompetiTest Keybindings

| Keybinding | Command | Description |
|---|---|---|
| `<leader>tp` | `:CompetiTest receive problem` | Listen on port `27121` to receive a problem from Competitive Companion |
| `<leader>tc` | `:CompetiTest receive contest` | Listen on port `27121` to receive an entire contest |
| `<leader>tr` | `:CompetiTest run` | Compile (`g++ -std=c++20`) and run code against test cases |
| `<leader>ta` | `:CompetiTest add_testcase` | Manually add a custom test case |
| `<leader>te` | `:CompetiTest edit_testcase` | Edit existing test cases |
| `<leader>td` | `:CompetiTest delete_testcase` | Delete a test case |
| `<leader>tu` | `:CompetiTest show_ui` | Toggle CompetiTest UI window |

---

## 📁 Repository Structure

```
~/.config/nvim/
├── init.lua
├── lazyvim.json
├── lua/
│   ├── config/
│   │   ├── lazy.lua
│   │   └── options.lua          # Indentation and editor options
│   └── plugins/
│       ├── colorscheme.lua      # Oscura VSCode theme configuration
│       ├── competitest.lua      # Competitive Companion setup & path formatting
│       └── completion.lua       # Blink.cmp snippet configuration
└── snippets/
    └── cpp.json                 # Custom C++ code snippets
```
