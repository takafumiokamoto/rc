return {
    "ej-shafran/compile-mode.nvim",
    branch = "latest",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "m00qek/baleia.nvim", tag = "v1.3.0" },
    },
    cmd = {
        "Compile",
        "Recompile",
        "NextError",
        "PrevError",
        "CurrentError",
        "FirstError",
        "NextErrorFollow",
        "PrevErrorFollow",
        "QuickfixErrors",
    },
    keys = {
        { "<leader>cc", "<cmd>Recompile<cr>", desc = "Recompile" },
        { "<leader>cC", "<cmd>Compile<cr>", desc = "Compile" },
        { "<leader>cn", "<cmd>NextError<cr>", desc = "Compile: Next Error" },
        { "<leader>cp", "<cmd>PrevError<cr>", desc = "Compile: Prev Error" },
    },
    config = function()
        vim.g.compile_mode = {
            input_word_completion = true,
            ansi_color = {
                kind = "render",
                baleia_options = {},
            },
            bang_expansion = true,
            focus_compilation_buffer = true,
            use_circular_error_navigation = true,
        }
    end,
}
