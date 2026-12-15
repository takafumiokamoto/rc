return {
    "folke/which-key.nvim",
    lazy = true,
    event = "VeryLazy",
    cmd = "WhichKey",
    opts = {
        spec = {
            { "<leader>b", group = "Buffer" },
            { "<leader>c", group = "Code / Compile" },
            { "<leader>d", group = "Debug" },
            { "<leader>f", group = "Find" },
            { "<leader>g", group = "Git" },
            { "<leader>l", group = "LSP / Diagnostics" },
            { "<leader>m", group = "Bookmarks" },
            { "<leader>n", group = "Neovide" },
            { "<leader>s", group = "Split" },
            { "<leader>t", group = "Tab" },
            { "<leader>u", group = "UI" },
            { "<leader>x", group = "Diagnostics / Quickfix" },
        },
        delay = 10000,
    },
    keys = {
        {
            "<leader>?",
            function()
                require("which-key").show({ global = false })
            end,
            desc = "Buffer Local Keymaps (which-key)",
        },
    },
}
