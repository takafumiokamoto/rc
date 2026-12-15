require("config.options")
require("config.keymaps")
require("config.lazy")
for _, path in ipairs(vim.fn.glob(vim.fn.stdpath("config") .. "/lsp/*.lua", false, true)) do
    vim.lsp.enable(vim.fn.fnamemodify(path, ":t:r"))
end
vim.lsp.linked_editing_range.enable()
vim.cmd("colorscheme mellifluous")
if vim.g.neovide then
    require("config.neovide")
end
