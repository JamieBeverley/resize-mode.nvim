# resize-mode.nvim

A Neovim plugin that adds a dedicated resize mode for quickly adjusting window dimensions.

## Features

- Toggle resize mode with a single keymap (`<leader>r` by default)
- Resize windows with `>`, `<`, `+`, `-` (remappable in config)
- Configurable step size
- Visual indicator in the statusline while active
- Any non-resize key exits the mode (and still performs its normal action)

## Installation

**lazy.nvim**
```lua
{
  "jamiebeverley/resize-mode.nvim",
  config = function()
    require("resize-mode").setup()
  end,
}
```

**packer.nvim**
```lua
use {
  "jamiebeverley/resize-mode.nvim",
  config = function()
    require("resize-mode").setup()
  end,
}
```

## Configuration

Call `setup()` with any options you want to override. All fields are optional.

```lua
require("resize-mode").setup({
  toggle_key = "<leader>r",  -- enter/exit resize mode
  keys = {
    widen   = ">",           -- increase window width
    narrow  = "<",           -- decrease window width
    taller  = "+",           -- increase window height
    shorter = "-",           -- decrease window height
  },
  step = 1,                  -- columns/lines changed per keypress
  indicator = {
    style   = "statusline",  -- "statusline" | "echo" | "none"
    message = "-- RESIZE --",
  },
})
```

### Example: hjkl keys

```lua
require("resize-mode").setup({
  keys = {
    widen   = "l",
    narrow  = "h",
    taller  = "k",
    shorter = "j",
  },
  step = 3,
})
```

## Usage

1. Open two or more splits.
2. Press `<leader>r` (or your configured `toggle_key`) to enter resize mode.
3. Use the resize keys to adjust the current window.
4. Press `<Esc>` or any non-resize key to exit. The key you pressed is still processed normally.

## Notes

- `<leader>r` may conflict with existing mappings. Override `toggle_key` in your `setup()` call if needed.
- The `"statusline"` indicator sets a window-local statusline override, which works alongside statusline plugins (lualine, heirline, etc.). If you see conflicts, try `indicator = { style = "echo" }`.
- Resize mode can only be entered from Normal mode in a non-floating window.
