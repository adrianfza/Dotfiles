-- Options are automatically loaded before lazy.nvim startup
--
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.termguicolors = true
vim.opt.laststatus = 3     -- single global statusline at the bottom
vim.opt.cmdheight = 0      -- hide blank command row under statusline
vim.opt.updatetime = 250   -- snappy diagnostics & gitsigns without extra CPU churn
vim.opt.timeoutlen = 300   -- crisp leader/which-key response
vim.opt.redrawtime = 1500  -- cap syntax redraw stalls on large files
