-- Neovim config matched to Noctalia + Kitty frosted glass
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.smartindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.scrolloff = 6
vim.opt.signcolumn = "yes"
vim.opt.wrap = false
vim.opt.laststatus = 3

-- Dark palette + transparent background to show Kitty blur
vim.cmd("colorscheme habamax")
local transparent_groups = {
  "Normal", "NormalNC", "NormalFloat", "SignColumn",
  "EndOfBuffer", "LineNr", "FoldColumn", "StatusLineNC",
}
for _, grp in ipairs(transparent_groups) do
  vim.api.nvim_set_hl(0, grp, { bg = "none" })
end
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#262834" })
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#cba6f7", bold = true })
vim.api.nvim_set_hl(0, "Visual", { bg = "#3b3f54" })
vim.api.nvim_set_hl(0, "StatusLine", { bg = "#1e2029", fg = "#cdd6f4" })
