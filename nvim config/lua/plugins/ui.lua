return {
  -- jvscholz colorscheme: solid Gruvbox dark (#282828, matching his kitty/theme.conf & doom-gruvbox)
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    opts = {
      contrast = "", -- #282828 dark background (matches jvscholz)
      transparent_mode = false,
      overrides = {
        -- Eliminate the mismatched #504945 bar at the bottom
        SignColumn = { bg = "#282828" },
        StatusLine = { fg = "#ebdbb2", bg = "#282828" },
        StatusLineNC = { fg = "#928374", bg = "#282828" },
        MsgArea = { bg = "#282828" },
        TabLineFill = { bg = "#282828" },

        -- Match jvscholz's muted Doom Emacs dashboard palette
        SnacksDashboardHeader = { fg = "#7c6f64" },
        SnacksDashboardIcon = { fg = "#d5c4a1" },
        SnacksDashboardDesc = { fg = "#ebdbb2" },
        SnacksDashboardKey = { fg = "#d65d0e" },
        SnacksDashboardFooter = { fg = "#7c6f64" },
        SnacksDashboardSpecial = { fg = "#d65d0e" },

        -- Blend nvim-tree sidebar cleanly into #282828
        NvimTreeNormal = { bg = "#282828" },
        NvimTreeNormalNC = { bg = "#282828" },
        NvimTreeEndOfBuffer = { fg = "#282828", bg = "#282828" },
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox",
    },
  },

  -- Flat, thin muted statusline matching jvscholz's bottom modeline
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      local ok, theme = pcall(require, "lualine.themes.gruvbox_dark")
      if ok then
        theme.normal.a = { fg = "#282828", bg = "#a89984", gui = "bold" }
        theme.normal.b = { fg = "#d5c4a1", bg = "#3c3836" }
        theme.normal.c = { fg = "#a89984", bg = "#32302f" }
        theme.inactive.c = { fg = "#7c6f64", bg = "#32302f" }
      end

      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        theme = ok and theme or "gruvbox_dark",
        component_separators = "",
        section_separators = "",
        disabled_filetypes = {
          statusline = {}, -- keep the thin statusline visible on the dashboard like jvscholz
          winbar = {},
        },
      })
    end,
  },

  -- Zero-conflict snacks.nvim dashboard styled after jvscholz (no footer, 7 clean items)
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        enabled = true,
        sections = {
          { section = "header" },
          { section = "keys", gap = 1, padding = 1 },
        },
        preset = {
          header = [[
                               __                
  ___     ___    ___   __  __ /\_\    ___ ___    
 / _ `\  / __`\ / __`\/\ \/\ \\/\ \  / __` __`\  
/\ \/\ \/\  __/\ \_\ \ \ \_/ |\ \ \/\ \/\ \/\ \ 
\ \_\ \_\ \____\ \____/\ \___/  \ \_\ \_\ \_\ \_\
 \/_/\/_/\/____/\/___/  \/__/    \/_/\/_/\/_/\/_/
]],
          keys = {
            { icon = " ", key = "e", desc = "New file", action = ":ene | startinsert" },
            { icon = " ", key = "f", desc = "Find file", action = ":Telescope find_files" },
            { icon = " ", key = "r", desc = "Recently opened files", action = ":Telescope oldfiles" },
            { icon = " ", key = "g", desc = "Find word", action = ":Telescope live_grep" },
            { icon = " ", key = "m", desc = "Jump to bookmarks", action = ":Telescope marks" },
            { icon = " ", key = "s", desc = "Open last session", section = "session" },
            { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          },
        },
      },
    },
  },

  -- Smooth window scrolling & resizing
  {
    "nvim-mini/mini.animate",
    opts = function(_, opts)
      opts.cursor = { enable = false }
      opts.scroll = { enable = true }
      opts.resize = { enable = true }
    end,
  },

  -- Fluid trailing cursor trail effect
  {
    "sphamba/smear-cursor.nvim",
    opts = {
      stiffness = 0.6,
      trailing_stiffness = 0.3,
      distance_stop_animating = 0.5,
    },
  },
}
