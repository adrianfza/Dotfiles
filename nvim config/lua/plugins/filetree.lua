return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup({
        sort = {
          sorter = "case_sensitive",
        },
        update_focused_file = { enable = true },
        view = { width = 35 },
        filters = {
          dotfiles = false, -- set to true if you want jvscholz's hidden dotfiles behavior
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
        git = { enable = true },
      })

      vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeFindFileToggle<cr>", { desc = "Toggle tree on current file" })
    end,
  },
}
