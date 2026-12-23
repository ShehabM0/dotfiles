return {
    {
        "nvim-lualine/lualine.nvim",
        event = "VeryLazy",

        opts = {
            options = {
                theme = "auto",
                globalstatus = true,
                section_separators = { left = "", right = "" },
                component_separators = { left = "", right = "" },
                disabled_filetypes = {
                    statusline = { "alpha", "dashboard" },
                },
            },

            sections = {
                lualine_a = { "mode" },
                lualine_b = { "branch", "diff", "diagnostics" },
                lualine_c = {
                    {
                        "filename",
                        path = 1, -- 0 = just filename, 1 = relative path, 2 = absolute path
                        symbols = {
                            modified = " ●",
                            readonly = " ",
                            unnamed = "[No Name]",
                            newfile = "[New]",
                        },
                    },
                },
                lualine_x = { "filetype", "encoding", "fileformat" },
                lualine_y = { "progress" },
                lualine_z = { "location" },
            },
        },
    },
}
