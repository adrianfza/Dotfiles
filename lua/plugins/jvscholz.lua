return {
  -- jvscholz: Comment.nvim (lazy on VeryLazy)
  {
    "numToStr/Comment.nvim",
    event = "VeryLazy",
    opts = {},
  },

  -- jvscholz: Seamless tmux pane navigation (only loads inside tmux so Windows WezTerm stays instant)
  {
    "christoomey/vim-tmux-navigator",
    cond = function()
      return vim.env.TMUX ~= nil
    end,
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
    },
    keys = {
      { "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>", desc = "Navigate Left (nvim/tmux)" },
      { "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>", desc = "Navigate Down (nvim/tmux)" },
      { "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>", desc = "Navigate Up (nvim/tmux)" },
      { "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>", desc = "Navigate Right (nvim/tmux)" },
      { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>", desc = "Navigate Previous (nvim/tmux)" },
    },
  },

  -- jvscholz: Telescope lazy-loaded only when explicitly called (dashboard uses faster Snacks.picker)
  {
    "nvim-telescope/telescope.nvim",
    lazy = true,
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make", cond = vim.fn.executable("make") == 1 },
    },
    opts = {
      defaults = {
        wrap_results = true,
        layout_strategy = "vertical",
        layout_config = {
          vertical = {
            width = 0.9,
            preview_cutoff = 10,
          },
        },
        mappings = {
          i = {
            ["<esc>"] = function(...)
              return require("telescope.actions").close(...)
            end,
            ["<C-Down>"] = function(...)
              return require("telescope.actions").cycle_history_next(...)
            end,
            ["<C-Up>"] = function(...)
              return require("telescope.actions").cycle_history_prev(...)
            end,
          },
        },
      },
      pickers = {
        lsp_references = { wrap_results = true },
        lsp_definitions = { wrap_results = true },
        diagnostics = { wrap_results = true },
        find_files = { wrap_results = true },
        buffers = { sort_mru = true, ignore_current_buffer = true },
      },
    },
    config = function(_, opts)
      local telescope = require("telescope")
      telescope.setup(opts)
      pcall(telescope.load_extension, "fzf")
    end,
    keys = {
      { "<leader>fo", function() require("telescope.builtin").oldfiles({ prompt_title = "Recent files", sort_mru = true }) end, desc = "Recent files" },
      { "<leader>fw", "<cmd>Telescope live_grep<cr>", desc = "Grep files" },
      { "<leader>fm", "<cmd>Telescope marks<cr>", desc = "Marks" },
      { "<leader>ld", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics" },
      { "<leader>fc", function() require("telescope.builtin").current_buffer_fuzzy_find() end, desc = "Grep this file" },
      { "<leader>:", function() require("telescope.builtin").command_history({ prompt_title = "Command history" }) end, desc = "Command history" },
      { "<leader>ls", function() require("telescope.builtin").lsp_document_symbols() end, desc = "Search symbols" },
    },
  },

  -- jvscholz: Ensure his Treesitter parsers are merged into your LazyVim list
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "c",
        "cpp",
        "lua",
        "vim",
        "vimdoc",
        "rust",
        "go",
        "javascript",
        "html",
      })
    end,
  },
}
