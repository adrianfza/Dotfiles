-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- Run current file: <F5> or <leader>rr  (code on the left, output on the right)
local run_buf

local function run_file()
  vim.cmd("silent! write")
  local file = vim.fn.expand("%:p")
  local dir = vim.fn.expand("%:p:h")
  local name = vim.fn.expand("%:t:r")
  local ft = vim.bo.filetype
  local cmd

  if ft == "cpp" or ft == "c" then
    local args = ft == "cpp" and { "g++", "-std=c++17" } or { "gcc", "-std=c11" }
    local outdir = vim.fn.stdpath("cache") .. "/run"
    vim.fn.mkdir(outdir, "p")
    local exe = outdir .. "/" .. name .. ".exe"
    vim.list_extend(args, { "-Wall", "-Wextra", file, "-o", exe })
    local out = vim.fn.system(args)
    if vim.v.shell_error ~= 0 then
      vim.fn.setqflist({}, " ", { title = "compile errors", lines = vim.split(out, "\n") })
      vim.cmd("botright copen")
      return
    end
    vim.cmd("cclose")
    cmd = { exe }
  elseif ft == "python" then
    cmd = { "python", file }
  elseif ft == "javascript" then
    cmd = { "node", file }
  else
    vim.notify("No run command set for filetype: " .. ft, vim.log.levels.WARN)
    return
  end

  if run_buf and vim.api.nvim_buf_is_valid(run_buf) then
    vim.api.nvim_buf_delete(run_buf, { force = true })
  end
  vim.cmd("botright vnew")
  vim.fn.termopen(cmd, { cwd = dir })
  run_buf = vim.api.nvim_get_current_buf()
  vim.cmd("startinsert")
end

vim.keymap.set("n", "<F5>", run_file, { desc = "Run current file" })
vim.keymap.set("n", "<leader>rr", run_file, { desc = "Run current file" })
