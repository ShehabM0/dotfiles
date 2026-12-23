return {
    {
        "nvim-treesitter/nvim-treesitter",
        tag = "v0.9.3",
        build = ":TSUpdate",

        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = {
                    "lua",
                    "vim",
                    "vimdoc",
                    "bash",
                    "c",
                    "cpp",
                    "java",
                    "python",
                    "javascript",
                    "typescript",
                    "json",
                    "yaml",
                    "html",
                    "css",
                    "sql",
                    "markdown",
                    "markdown_inline",
                },

                highlight = {
                    enable = true,
                },

                indent = {
                    enable = true,
                },
            })
        end,
    },
}

