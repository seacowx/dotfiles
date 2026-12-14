return {
    {
        "stevearc/conform.nvim",
        -- event = 'BufWritePre', -- uncomment for format on save
        opts = require "configs.conform",
    },

    -- These are some examples, uncomment them if you want to see them work!
    {
        "sindrets/diffview.nvim",
        lazy = false,
    },
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("nvchad.configs.lspconfig").defaults()
            require "configs.lspconfig"

            -- override NvChad's diagnostic settings so only tiny-inline-diagnostic shows inline text
            vim.diagnostic.config { virtual_text = false }
        end,
    },
    {
        "github/copilot.vim",
        lazy = false,
    },

    -- {
    -- 	"nvim-treesitter/nvim-treesitter",
    -- 	opts = {
    -- 		ensure_installed = {
    -- 			"vim", "lua", "vimdoc",
    --      "html", "css"
    -- 		},
    -- 	},
    -- },
    {
        "rshkarin/mason-nvim-lint",
        event = "VeryLazy",
        dependencies = { "nvim-lint" },
        config = function()
            require "configs.mason-lint"
        end,
    },
    {
        "mfussenegger/nvim-lint",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require "configs.lint"
        end,
    },
    {
        "zapling/mason-conform.nvim",
        event = "VeryLazy",
        dependencies = { "conform.nvim" },
        config = function()
            require "configs.mason-conform"
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        event = "VeryLazy",
        dependencies = { "nvim-lspconfig" },
        config = function()
            require "configs.mason-lspconfig"
        end,
    },
    {
        "kylechui/nvim-surround",
        version = "*", -- Use for stability; omit to use `main` branch for the latest features
        event = "VeryLazy",
        config = function()
            require("nvim-surround").setup {
                -- Configuration here, or leave empty to use defaults
            }
        end,
    },
    {
        "kkoomen/vim-doge",
        lazy = false,
    },
    {
        "folke/todo-comments.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        lazy = false,
        opts = {},
    },
    {
        "nvim-treesitter/nvim-treesitter-context",
        lazy = false,
    },
    {
        "m-demare/hlargs.nvim",
        lazy = false,
    },
    {
        "karb94/neoscroll.nvim",
        config = function()
            require("neoscroll").setup {}
        end,
    },
    {
        "rachartier/tiny-inline-diagnostic.nvim",
        event = "VeryLazy",
        priority = 1000,
        opts = {},
    },
    {
        "nvzone/showkeys",
        cmd = "ShowkeysToggle",
    },
    {
        "shellRaining/hlchunk.nvim",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("hlchunk").setup {}
        end,
    },
    {
        "kdheepak/lazygit.nvim",
        lazy = true,
        cmd = {
            "LazyGit",
            "LazyGitConfig",
            "LazyGitCurrentFile",
            "LazyGitFilter",
            "LazyGitFilterCurrentFile",
        },
        -- optional for floating window border decoration
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        -- setting the keybinding for LazyGit with 'keys' is recommended in
        -- order to load the plugin when the command is run for the first time
        keys = {
            { "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
        },
    },
    {
        {
            "ngtuonghy/live-server-nvim",
            event = "VeryLazy",
            build = ":LiveServerInstall",
            config = function()
                require("live-server-nvim").setup {}
            end,
        },
    },
    {
        {
            "shortcuts/no-neck-pain.nvim",
            version = "*",
            lazy = false,
        },
    },
    {
        "nvzone/floaterm",
        dependencies = "nvzone/volt",
        opts = {},
        cmd = "FloatermToggle",
    },
    {
        "gisketch/triforce.nvim",
        dependencies = {
            "nvzone/volt",
        },
        config = function()
            require("triforce").setup {
                -- Optional: Add your configuration here
                keymap = {
                    show_profile = "<leader>tp", -- Open profile with <leader>tp
                },
            }
        end,
    },
    {
        "lervag/vimtex",
        dir = vim.fn.stdpath "config" .. "/start/vimtex",
        lazy = false,
        init = function()
            if vim.fn.has "mac" == 1 then
                vim.g.vimtex_view_method = "general"
                vim.g.vimtex_view_general_viewer = "galleypdf"
                vim.g.vimtex_view_general_options = "forward -g -l @line -c @col -s @tex @pdf"
            else
                vim.g.vimtex_view_method = "zathura_simple"
            end
            vim.g.vimtex_compiler_method = "latexmk"
            vim.g.vimtex_compiler_latexmk_engines = { _ = "-pdf" }
        end,
    },
}
