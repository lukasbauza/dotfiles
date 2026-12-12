vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.cursorline = true

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.colorcolumn = "100"
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.wrap = true

vim.opt.undofile = true
vim.opt.clipboard = "unnamedplus"
-- vim.g.clipboard = "osc52"

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.termguicolors = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "auto"

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.o.exrc = true

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
    vim.opt_local.breakindentopt = "list:-1"
    vim.opt_local.formatlistpat =
      [[^\s*\([-*+]\|\d\+\.\)\s\+]]
  end,
})

