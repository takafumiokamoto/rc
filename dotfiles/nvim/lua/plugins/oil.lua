return {
    "stevearc/oil.nvim",
    dependencies = { "DaikyXendo/nvim-material-icon" },
    lazy = false,
    config = function()
        require("oil").setup({
            columns = {
                "permissions",
                "size",
                "mtime",
                "icon",
            },
            skip_confirm_for_simple_edits = false,
            lsp_file_methods = {
                enabled = true,
                autosave_changes = true,
            },
            view_options = {
                show_hidden = true,
            },
            float = {
                padding = 2,
                max_width = 0.8,
                max_height = 0.8,
                border = nil,
                win_options = {
                    winblend = 0,
                },
            },
        })
        vim.keymap.set("n", "-", "<CMD>Oil --float<CR>", { desc = "Open parent directory" })
    end,
}
