return {
    "nvim-tree/nvim-tree.lua",
    lazy = true,
    dependencies = { "DaikyXendo/nvim-material-icon" },
    cmd = {
        "NvimTreeToggle",
        "NvimTreeOpen",
        "NvimTreeClose",
        "NvimTreeFocus",
        "NvimTreeFindFile",
        "NvimTreeFindFileToggle",
    },
    keys = {
        { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Toggle File Tree" },
    },
    opts = {
        disable_netrw = false,
        hijack_netrw = false,
        hijack_directories = {
            enable = false,
            auto_open = false,
        },
        renderer = {
            group_empty = true,
            highlight_git = "name",
            highlight_diagnostics = "name",
        },
        filters = {
            dotfiles = false,
            git_ignored = false,
        },
        git = {
            enable = true,
            show_on_dirs = true,
            show_on_open_dirs = true,
        },
        diagnostics = {
            enable = true,
            show_on_dirs = true,
            show_on_open_dirs = true,
        },
    },
}
