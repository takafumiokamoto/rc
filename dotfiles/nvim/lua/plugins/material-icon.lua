return {
    "DaikyXendo/nvim-material-icon",
    specs = {
        { "nvim-tree/nvim-web-devicons", enabled = false, optional = true },
    },
    config = function()
        require("nvim-web-devicons").setup({})
    end,
}
