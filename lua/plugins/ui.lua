return {
  -- jvscholz colorscheme: solid Gruvbox dark (#282828 from his kitty/theme.conf)
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      contrast = "", -- #282828 warm charcoal background
      transparent_mode = false,
      overrides = {
        -- Keep bottom/side bars matched to #282828 (no stray #504945 bar)
        SignColumn = { bg = "#282828" },
        StatusLine = { fg = "#ebdbb2", bg = "#282828" },
        StatusLineNC = { fg = "#928374", bg = "#282828" },
        MsgArea = { bg = "#282828" },
        TabLineFill = { bg = "#282828" },

        -- jvscholz dashboard palette: gold logo, cream labels, red keys, green startup accents
        SnacksDashboardHeader = { fg = "#d79921" },
        SnacksDashboardIcon = { fg = "#d5c4a1" },
        SnacksDashboardDesc = { fg = "#ebdbb2" },
        SnacksDashboardKey = { fg = "#fb4934" },
        SnacksDashboardFooter = { fg = "#a89984" },
        SnacksDashboardSpecial = { fg = "#b8bb26" },
        SnacksDashboardTitle = { fg = "#d3869b" },
        SnacksDashboardFile = { fg = "#ebdbb2" },
        SnacksDashboardDir = { fg = "#928374" },

        -- jvscholz file tree colors (green folders, mauve root, gold special files, red/green git)
        NvimTreeNormal = { fg = "#ebdbb2", bg = "#282828" },
        NvimTreeNormalNC = { fg = "#ebdbb2", bg = "#282828" },
        NvimTreeEndOfBuffer = { fg = "#282828", bg = "#282828" },
        NvimTreeRootFolder = { fg = "#d3869b", bold = true },
        NvimTreeFolderName = { fg = "#b8bb26" },
        NvimTreeOpenedFolderName = { fg = "#b8bb26", bold = true },
        NvimTreeEmptyFolderName = { fg = "#98971a" },
        NvimTreeFolderIcon = { fg = "#98971a" },
        NvimTreeIndentMarker = { fg = "#504945" },
        NvimTreeSpecialFile = { fg = "#fabd2f", underline = true },
        NvimTreeGitDirty = { fg = "#fb4934" },
        NvimTreeGitStaged = { fg = "#b8bb26" },
        NvimTreeGitNew = { fg = "#fabd2f" },
        NvimTreeGitDeleted = { fg = "#cc241d" },
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox",
    },
  },

  -- Flat, muted Gruvbox statusline with red/green/yellow mode badges matching jvscholz
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
      local ok, theme = pcall(require, "lualine.themes.gruvbox_dark")
      if ok then
        theme.normal.a = { fg = "#282828", bg = "#a89984", gui = "bold" }
        theme.normal.b = { fg = "#ebdbb2", bg = "#3c3836" }
        theme.normal.c = { fg = "#a89984", bg = "#32302f" }
        theme.insert.a = { fg = "#282828", bg = "#b8bb26", gui = "bold" }
        theme.visual.a = { fg = "#282828", bg = "#fabd2f", gui = "bold" }
        theme.command.a = { fg = "#282828", bg = "#fb4934", gui = "bold" }
        theme.replace.a = { fg = "#282828", bg = "#cc241d", gui = "bold" }
        theme.inactive.c = { fg = "#7c6f64", bg = "#32302f" }
      end

      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        theme = ok and theme or "gruvbox_dark",
        component_separators = "",
        section_separators = "",
        disabled_filetypes = {
          statusline = {},
          winbar = {},
        },
      })
    end,
  },

  -- Keep your lowercase "neovim" logo + restore all 10 original LazyVim menu options & footer
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        enabled = true,
        preset = {
          header = [[
                               __                
  ___     ___    ___   __  __ /\_\    ___ ___    
 / _ `\  / __`\ / __`\/\ \/\ \\/\ \  / __` __`\  
/\ \/\ \/\  __//\ \_\ \ \ \_/ |\ \ \/\ \/\ \/\ \ 
\ \_\ \_\ \____\ \____/\ \___/  \ \_\ \_\ \_\ \_\
 \/_/\/_/\/____/\/___/  \/__/    \/_/\/_/\/_/\/_/
]],
        },
      },
    },
  },

  -- Snappy mini.animate (80ms total instead of sluggish 250ms default; set enable = false for instant 0ms)
  {
    "nvim-mini/mini.animate",
    opts = function(_, opts)
      local animate = require("mini.animate")
      opts.cursor = { enable = false }
      opts.scroll = {
        enable = true,
        timing = animate.gen_timing.linear({ duration = 80, unit = "total" }),
      }
      opts.resize = {
        enable = true,
        timing = animate.gen_timing.linear({ duration = 80, unit = "total" }),
      }
    end,
  },

  -- Faster, tighter smear-cursor trail without lag
  {
    "sphamba/smear-cursor.nvim",
    opts = {
      stiffness = 0.85,
      trailing_stiffness = 0.6,
      distance_stop_animating = 0.5,
    },
  },
}
