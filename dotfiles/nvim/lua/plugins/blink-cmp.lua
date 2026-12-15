return {
    "saghen/blink.cmp",
    dependencies = {
        "saghen/blink.lib",
        "rafamadriz/friendly-snippets",
    },
    build = function()
        require("blink.cmp").build():wait()
    end,

    opts = {
        keymap = {
            preset = "default",
            ["<C-l>"] = { "show" },
        },
        term = { enabled = false },
        completion = { documentation = { auto_show = true } },
        sources = { default = { "lsp", "path", "snippets", "buffer" } },
        fuzzy = { implementation = "rust" },
    },
}
