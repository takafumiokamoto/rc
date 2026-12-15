return {
    {
        "NTBBloodbath/doom-one.nvim",
        lazy = true,
        config = function()
            -- Override the palette's background (default: #282c34)
            require("doom-one.colors").dark.bg = "#1a1a1a"
        end,
    },
    {
        "danilo-augusto/vim-afterglow",
        lazy = true,
    },
    {
        "ramojus/mellifluous.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("mellifluous").setup({
                color_overrides = {
                    dark = {
                        bg = function()
                            --return require("mellifluous.color").new("#202224")
                            return require("mellifluous.color").new("#1a1a1a")
                        end,
                    },
                },
                flat_background = {
                    line_numbers = true,
                    cursor_line_number = true,
                    floating_windows = true,
                    file_tree = true,
                },
                highlight_overrides = {
                    dark = function(highlighter, colors)
                        highlighter.set("NvimTreeRootFolder", { fg = colors.fg })
                    end,
                },
            })
        end,
    },
}
