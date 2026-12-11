return {
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        event = "VeryLazy",
        config = function()
            local colors = {
                base = "#171717",
                crust = "#111111",
                text = "#E0E0E0",
                subtext1 = "#C4C4C4",
                subtext0 = "#AFAFAF",
                overlay1 = "#626262",

red     = "#E58B7D",
orange  = "#F08A45",
yellow  = "#E4C681",
green   = "#B2C99C",
teal    = "#9ACBBE",
blue    = "#9BB3DE",
lavender = "#C5A5CB",
pink    = "#E3B3B3",
            }

            require("lualine").setup({
                options = {
theme = {
    normal = {
        a = { fg = colors.crust, bg = colors.orange, gui = "bold" },
        b = { fg = colors.subtext1, bg = colors.base },
        c = { fg = colors.subtext1, bg = colors.base },
    },
    insert = {
        a = { fg = colors.crust, bg = colors.green, gui = "bold" },
        b = { fg = colors.subtext1, bg = colors.base },
        c = { fg = colors.subtext1, bg = colors.base },
    },
    visual = {
        a = { fg = colors.crust, bg = colors.lavender, gui = "bold" },
        b = { fg = colors.subtext1, bg = colors.base },
        c = { fg = colors.subtext1, bg = colors.base },
    },
    replace = {
        a = { fg = colors.crust, bg = colors.yellow, gui = "bold" },
        b = { fg = colors.subtext1, bg = colors.base },
        c = { fg = colors.subtext1, bg = colors.base },
    },
    command = {
        a = { fg = colors.crust, bg = colors.teal, gui = "bold" },
        b = { fg = colors.subtext1, bg = colors.base },
        c = { fg = colors.subtext1, bg = colors.base },
    },
    inactive = {
        a = { fg = colors.overlay1, bg = colors.base },
        b = { fg = colors.overlay1, bg = colors.base },
        c = { fg = colors.overlay1, bg = colors.base },
    },
},

                    section_separators = "",
                    component_separators = "",
                    globalstatus = true,
                },

sections = {
    lualine_a = {
        {
            "mode",
            fmt = function(str)
                return str:sub(1, 1)
            end,
        },
    },

    lualine_b = {
        -- {
        --     "branch",
        --     icon = "↳",
        -- },
        -- {
        --     "diff",
        --     symbols = {
        --         added = "+",
        --         modified = "~",
        --         removed = "-",
        --     },
        -- },
    },

    lualine_c = {
        {
            "filename",
            path = 1,
            symbols = {
                modified = " •",
                readonly = " [RO]",
                unnamed = "[No Name]",
            },
        },
    },

    lualine_x = {
        {
            "diagnostics",
            symbols = {
                error = "× ",
                warn = "! ",
                info = "i ",
                hint = "? ",
            },
        },
        {
            "filetype",
            colored = false,
            color = { fg = colors.subtext1 },
            icon_only = true,
        },
    },

    lualine_y = {},

lualine_z = {
    {
        "location",
        fmt = function()
            return string.format("%d:%d", vim.fn.line("."), vim.fn.col("."))
        end,
    },
},
},           })
        end,
    },
}

