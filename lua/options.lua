require "nvchad.options"

-- add yours here!
local is_pwsh = vim.fn.executable "pwsh" == 1
vim.opt.shell = is_pwsh and "pwsh" or "powershell"

vim.opt.shellcmdflag =
  "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();$PSDefaultParameterValues['Out-File:Encoding']='utf8';Remove-Alias -Force -ErrorAction SilentlyContinue tee;"
vim.opt.shellredir = '2>&1 | %%{ "$_" } | Out-File %s; exit $LastExitCode'
vim.opt.shellpipe = '2>&1 | %%{ "$_" } | tee %s; exit $LastExitCode'
vim.opt.shellquote = ""
vim.opt.shellxquote = ""
vim.opt.autochdir = true

local o = vim.o
o.cursorlineopt = "both" -- to enable cursorline!
