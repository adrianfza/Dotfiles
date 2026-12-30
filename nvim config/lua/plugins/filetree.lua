return {
  -- Disable neo-tree so only one file tree is active (faster startup & less watcher overhead)
  { "nvim-neo-tree/neo-tree.nvim", enabled = false },

  {
    "nvim-tree/nvim-tree.lua",
    lazy = true,
    cmd = { "NvimTreeToggle", "NvimTreeFindFileToggle", "NvimTreeOpen", "NvimTreeFocus" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeFindFileToggle<cr>", desc = "Toggle tree on current file" },
    },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    init = function()
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1
    end,
    opts = {
      sort = {
        sorter = "case_sensitive",
      },
      update_focused_file = { enable = true },
      view = { width = 35 },
      filters = {
        dotfiles = false, -- set to true to hide dotfiles like jvscholz
      },
      renderer = {
        group_empty = true,
        highlight_git = "name",
        highlight_opened_files = "name",
        indent_markers = { enable = true },
        icons = {
          show = {
            file = true,
            folder = true,
            folder_arrow = true,
            git = true,
          },
          glyphs = {
            folder = {
              arrow_closed = "⏵",
              arrow_open = "⏷",
            },
            git = {
              unstaged = "✗",
              staged = "✓",
              unmerged = "⌥",
              renamed = "➜",
              untracked = "★",
              deleted = "⊖",
              ignored = "◌",
            },
          },
        },
      },
      diagnostics = { enable = true },
      git = {
        enable = true,
        timeout = 200, -- prevent slow git.exe calls from freezing the tree on Windows
      },
      filesystem_watchers = {
        enable = true,
        ignore_dirs = { "node_modules", ".git", "build", "target", "dist" },
      },
    },
  },
}
