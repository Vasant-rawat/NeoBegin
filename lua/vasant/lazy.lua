local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)


require("lazy").setup({
    -- Core dependencies
    { "nvim-lua/plenary.nvim" },
    { "nvim-tree/nvim-web-devicons" },
    { "MunifTanjim/nui.nvim" },


    {
        'nvim-flutter/flutter-tools.nvim',
        lazy = false,
        dependencies = {
            'nvim-lua/plenary.nvim',
            'stevearc/dressing.nvim', -- optional for vim.ui.select
        },
        config = function()
            require("flutter-tools").setup {}
        end,
    },
    {
        "sphamba/smear-cursor.nvim",
        opts = {
            stiffness = 0.8,                      -- 0.6      [0, 1]
            trailing_stiffness = 0.5,             -- 0.4      [0, 1]
            stiffness_insert_mode = 0.7,          -- 0.5      [0, 1]
            trailing_stiffness_insert_mode = 0.7, -- 0.5      [0, 1]
            damping = 0.8,                        -- 0.65     [0, 1]
            damping_insert_mode = 0.8,            -- 0.7      [0, 1]
            distance_stop_animating = 0.5,        -- 0.1      > 0

        },
    },

    -- Colors
    {
        "ellisonleao/gruvbox.nvim",
        priority = 1000,
        config = function()
            vim.o.background = "dark"
            require("gruvbox").setup({
                contrast = "soft",
            })
            vim.cmd.colorscheme("gruvbox")
        end,
    },
    -- Status Line
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("lualine").setup({
                options = {
                    theme = "gruvbox",
                    component_separators = { left = "|", right = "|" },
                    section_separators = { left = "", right = "" },
                },
    {

        "ajbucci/ipynb.nvim",
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "neovim/nvim-lspconfig",
            -- "nvim-tree/nvim-web-devicons", -- optional, for language icons
            -- "folke/snacks.nvim", -- optional, for inline images
        },
        opts = {},
    },
            })
        end,
    },

    -- Buffer Line
    {
        "akinsho/bufferline.nvim",
        version = "*",
        dependencies = "nvim-tree/nvim-web-devicons",
        config = function()
            vim.opt.sessionoptions = "buffers,curdir,folds,help,tabpages,terminal,globals"

            -- Set up tab behavior
            vim.o.hidden = true -- Allow buffers to be hidden without saving

            require("bufferline").setup({
                options = {
                    mode = "tabs",
                    separator_style = "slant",
                    show_buffer_close_icons = true,
                    show_close_icon = true,
                    color_icons = true,
                    enforce_regular_tabs = true,
                    always_show_bufferline = true,
                    show_tab_indicators = true,
                    diagnostics = "nvim_lsp",
                    diagnostics_indicator = function(count, level)
                        local icon = level:match("error") and " " or " "
                        return " " .. icon .. count
                    end,
                    offsets = {
                        {
                            filetype = "neo-tree",
                            text = "File Explorer",
                            highlight = "Directory",
                            separator = true
                        }
                    },
                    hover = {
                        enabled = true,
                        delay = 200,
                        reveal = { 'close' }
                    },
                    indicator = {
                        icon = '▎',
                        style = 'icon',
                    },
                    modified_icon = '●',
                    close_icon = '',
                    left_trunc_marker = '',
                    right_trunc_marker = '',
                    max_name_length = 18,
                    max_prefix_length = 15,
                    truncate_names = true,
                    tab_size = 18,
                },
                highlights = {
                    separator = {
                        fg = { attribute = "bg", highlight = "TabLine" },
                        bg = { attribute = "bg", highlight = "TabLine" },
                    },
                    separator_selected = {
                        fg = { attribute = "bg", highlight = "TabLine" },
                        bg = { attribute = "bg", highlight = "Normal" }
                    },
                    background = {
                        fg = { attribute = "fg", highlight = "TabLine" },
                        bg = { attribute = "bg", highlight = "TabLine" }
                    },
                    buffer_selected = {
                        fg = { attribute = "fg", highlight = "Normal" },
                        bg = { attribute = "bg", highlight = "Normal" },
                        bold = true,
                        italic = true,
                    },
                    fill = {
                        bg = { attribute = "bg", highlight = "TabLineFill" }
                    }
                },
            })
            -- Auto-create new tabs for new files
            local function create_new_tab()
                vim.cmd('tabnew %')
            end

            -- Keymaps for tab navigation
            vim.keymap.set('n', '<Tab>', '<Cmd>BufferLineCycleNext<CR>', {})
            vim.keymap.set('n', '<S-Tab>', '<Cmd>BufferLineCyclePrev<CR>', {})
            vim.keymap.set('n', '<Leader>1', '<Cmd>BufferLineGoToBuffer 1<CR>', {})
            vim.keymap.set('n', '<Leader>2', '<Cmd>BufferLineGoToBuffer 2<CR>', {})
            vim.keymap.set('n', '<Leader>3', '<Cmd>BufferLineGoToBuffer 3<CR>', {})
            vim.keymap.set('n', '<Leader>4', '<Cmd>BufferLineGoToBuffer 4<CR>', {})
            vim.keymap.set('n', '<Leader>5', '<Cmd>BufferLineGoToBuffer 5<CR>', {})
            vim.keymap.set('n', '<Leader>$', '<Cmd>BufferLineGoToBuffer -1<CR>', {})
            vim.keymap.set('n', '<Leader>x', '<Cmd>BufferLinePickClose<CR>', {})
            vim.keymap.set('n', '<Leader>X', '<Cmd>BufferLineCloseOthers<CR>', {})
            vim.keymap.set('n', '<Leader>p', '<Cmd>BufferLinePick<CR>', {})
            vim.keymap.set('n', '<Leader>tp', '<Cmd>BufferLineTogglePin<CR>', {})
            vim.keymap.set('n', '<Leader>tn', create_new_tab, {})
        end,
    },

    -- Indent Guides
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        config = function()
            require("ibl").setup({
                indent = {
                    char = "│",
                },
                scope = {
                    enabled = true,
                    show_start = true,
                },
            })
        end,
    },

    -- Colorizer
    {
        "NvChad/nvim-colorizer.lua",
        config = function()
            require("colorizer").setup()
        end,
    },

    -- Telescope
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            require("telescope").setup({})
        end,
    },

    {
        'dmtrKovalenko/fff.nvim',
        build = function()
            -- downloads a prebuilt binary or falls back to cargo build
            require("fff.download").download_or_build_binary()
        end,
        opts = {
            lazy_sync = true, -- don't auto-index at startup (prevents SIGSEGV when nvim opens in ~/)
            debug = {
                enabled = true,
                show_scores = true,
            },
        },
        lazy = false, -- the plugin lazy-initialises itself
        keys = {
            { "ff", function() require('fff').find_files() end, desc = 'FFFind files' },
            { "fg", function() require('fff').live_grep() end,  desc = 'LiFFFe grep' },
            {
                "fz",
                function() require('fff').live_grep({ grep = { modes = { 'fuzzy', 'plain' } } }) end,
                desc = 'Live fffuzy grep',
            },
            {
                "fc",
                function() require('fff').live_grep({ query = vim.fn.expand("<cword>") }) end,
                desc = 'Search current word',
            },
        },
    },

    -- Neo-tree
    {
        'stevearc/oil.nvim',
        ---@module 'oil'
        ---@type oil.SetupOpts
        opts = {},
        -- Optional dependencies
        dependencies = { { "nvim-mini/mini.icons", opts = {} } },
        --dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
        lazy = false,

        config = function()
            require("oil").setup {
                columns = { "icon" },
                keymaps = {
                    ["<C-h>"] = false,
                    ["<M-h>"] = "actions.select_split",
                },
                view_option = { show_hidden = true
                ,
                    is_hidden_file = function(name, _)
                        return name == ".git" or name == "node_modules"
                    end,

                },
            }
        end
    },


    -- lazy.nvim
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        opts = {
            -- add any options here
        },
        dependencies = {
            -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
            "MunifTanjim/nui.nvim",
            -- OPTIONAL:
            --   `nvim-notify` is only needed, if you want to use the notification view.
            --   If not available, we use `mini` as the fallback
            "rcarriga/nvim-notify",
        }
    },

    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",

        config = function()
            require("nvim-treesitter").setup()
        end,
    },
    -- Treesitter
    --
    --[[{
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").setup({
                ensure_installed = {
                    "lua", "vim", "javascript", "typescript", "python", "rust",
                    "go", "c", "cpp", "java", "html", "css", "json", "yaml",
                    "markdown", "bash", "dockerfile", "gitignore"
                },
                sync_install = false,
                auto_install = true,
                highlight = {
                    enable = true,
                    additional_vim_regex_highlighting = false,
                },
                indent = {
                    enable = true,
                },
                incremental_selection = {
                    enable = true,
                    keymaps = {
                        init_selection = "<C-space>",
                        node_incremental = "<C-space>",
                        scope_incremental = "<C-s>",
                        node_decremental = "<C-backspace>",
                    },
                },
                textobjects = {
                    select = {
                        enable = true,
                        lookahead = true,
                        keymaps = {
                            ["af"] = "@function.outer",
                            ["if"] = "@function.inner",
                            ["ac"] = "@class.outer",
                            ["ic"] = "@class.inner",
                        },
                    },
                },
            })
        end,
    },

--]]
    -- Better Syntax Highlighting
    {
        "folke/trouble.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("trouble").setup({
                position = "bottom",
                height = 10,
                width = 50,
                icons = true,
                mode = "workspace_diagnostics",
                fold_open = "v",
                fold_closed = ">",
                group = true,
                padding = true,
                action_keys = {
                    close = "q",
                    cancel = "<esc>",
                    refresh = "r",
                    jump = { "<cr>", "<tab>" },
                    open_split = { "<c-x>" },
                    open_vsplit = { "<c-v>" },
                    open_tab = { "<c-t>" },
                    jump_close = { "o" },
                    toggle_mode = "m",
                    toggle_preview = "P",
                    hover = "K",
                    preview = "p",
                    close_folds = { "zM", "zm" },
                    open_folds = { "zR", "zr" },
                    toggle_fold = { "zA", "za" },
                    previous = "k",
                    next = "j"
                },
            })
        end,
    },

    -- Navigation
    {
        "ThePrimeagen/harpoon",
        branch = "harpoon2",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            require("harpoon").setup({})
        end,
    },

   
    -- Git
    {
        "tpope/vim-fugitive",
        config = function()
            vim.keymap.set("n", "<leader>gs", vim.cmd.Git)
        end,
    },

    -- Other tools
    {
        "mbbill/undotree",
        config = function()
            vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle)
        end,
    },

    -- Terminal
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        config = function()
            require("toggleterm").setup()
        end,
    },

    -- LSP and Completion (native Neovim 0.11+ API)
    {
        'neovim/nvim-lspconfig',
        dependencies = {
            { 'williamboman/mason.nvim', config = true },
            'williamboman/mason-lspconfig.nvim',
            { 'hrsh7th/nvim-cmp' },
            { 'hrsh7th/cmp-nvim-lsp' },
            { 'hrsh7th/cmp-buffer' },
            { 'hrsh7th/cmp-path' },
            { 'saadparwaiz1/cmp_luasnip' },
            { 'L3MON4D3/LuaSnip' },
            { 'rafamadriz/friendly-snippets' },
        },
        config = function()
            require('mason').setup({})
            require('mason-lspconfig').setup({
                ensure_installed = { 'lua_ls', 'ts_ls', 'eslint' },
                automatic_installation = true,
            })

            -- LSP keymaps (attached to all servers)
            vim.api.nvim_create_autocmd('LspAttach', {
                group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
                callback = function(event)
                    local map = function(keys, func, desc)
                        vim.keymap.set('n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
                    end
                    map('gd', vim.lsp.buf.definition, 'Go to definition')
                    map('gr', vim.lsp.buf.references, 'Go to references')
                    map('K', vim.lsp.buf.hover, 'Hover')
                    map('<leader>ca', vim.lsp.buf.code_action, 'Code action')
                    map('<leader>rn', vim.lsp.buf.rename, 'Rename')
                    map('<leader>d', vim.diagnostic.open_float, 'Diagnostics')
                    map('[d', vim.diagnostic.goto_prev, 'Prev diagnostic')
                    map(']d', vim.diagnostic.goto_next, 'Next diagnostic')
                    map('<leader>f', vim.lsp.buf.format, 'Format')
                    map('<leader>vws', vim.lsp.buf.workspace_symbol, 'Workspace symbols')
                    map('<C-h>', vim.lsp.buf.signature_help, 'Signature help', { 'i', 'n' })
                end,
            })

            -- Server configurations using new vim.lsp.config API
            vim.lsp.config('lua_ls', {
                settings = {
                    Lua = {
                        diagnostics = { globals = { 'vim' } },
                        workspace = { checkThirdParty = false },
                    },
                },
            })

            -- TypeScript Language Server (managed by Mason)
            vim.lsp.config('ts_ls', {})

            vim.lsp.config('eslint', {})

            -- Enable servers
            vim.lsp.enable({ 'lua_ls', 'ts_ls', 'eslint' })

            -- Completion setup
            local cmp = require('cmp')
            local luasnip = require('luasnip')
            require('luasnip.loaders.from_vscode').lazy_load()

            cmp.setup({
                snippet = {
                    expand = function(args) luasnip.lsp_expand(args.body) end,
                },
                window = {
                    completion = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },
                sources = {
                    { name = 'nvim_lsp' },
                    { name = 'luasnip' },
                    { name = 'buffer' },
                    { name = 'path' },
                },
                mapping = cmp.mapping.preset.insert({
                    ['<C-p>'] = cmp.mapping.select_prev_item(),
                    ['<C-n>'] = cmp.mapping.select_next_item(),
                    ['<C-y>'] = cmp.mapping.confirm({ select = true }),
                    ['<CR>'] = cmp.mapping.confirm({ select = true }),
                    ['<C-Space>'] = cmp.mapping.complete(),
                    ['<Tab>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then cmp.select_next_item()
                        elseif luasnip.expand_or_jumpable() then luasnip.expand_or_jump()
                        else fallback() end
                    end, { 'i', 's' }),
                    ['<S-Tab>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then cmp.select_prev_item()
                        elseif luasnip.jumpable(-1) then luasnip.jump(-1)
                        else fallback() end
                    end, { 'i', 's' }),
                }),
            })
        end
    },
    {
        "andweeb/presence.nvim",
        event = "VeryLazy",
        opts = {
            -- Rich Presence aesthetics
            main_image = "language",   -- "neovim" or "language" or "file"
            show_time = true,
            client_id = "1585605538303967236",

            -- Custom images/assets
            neovim_image_text = "The One True Text Editor",
            enable_line_number = true,

            -- File assets for custom icons by extension
            file_assets = {
                -- ["main.py"] = { name = "Python", asset = "python" },
                -- ["package.json"] = { name = "Node", asset = "nodejs" },
                -- [".git/config"] = { name = "Git", asset = "git" },
            },

            -- Text formatting for beautiful presence
            editing_text = "Editing %s",
            file_explorer_text = "Browsing %s",
            git_commit_text = "Committing changes",
            plugin_manager_text = "Managing plugins",
            reading_text = "Reading %s",
            workspace_text = "Working on %s",

            -- Buttons (add clickable links)
            buttons = {
                { label = "GitHub", url = "https://github.com/Vasant-rawat" },
                { label = "Neovim", url = "https://neovim.io" },
            },

            -- Debounce to avoid RPC spamming
            debounce_timeout = 5,
        },
    },
    {
        "goolord/alpha-nvim",
        event = "VimEnter",
        config = function()
            local alpha = require("alpha")
            local dashboard = require("alpha.themes.dashboard")

            -- Set header
            dashboard.section.header.val = {
                [[   ⣴⣶⣤⡤⠦⣤⣀⣤⠆     ⣈⣭⣭⣿⣶⣿⣦⣼⣆         ]],
                [[    ⠉⠻⢿⣿⠿⣿⣿⣶⣦⠤⠄⡠⢾⣿⣿⡿⠋⠉⠉⠻⣿⣿⡛⣦       ]],
                [[          ⠈⢿⣿⣟⠦ ⣾⣿⣿⣷⠄⠄⠄⠄⠻⠿⢿⣿⣧⣄     ]],
                [[           ⣸⣿⣿⢧ ⢻⠻⣿⣿⣷⣄⣀⠄⠢⣀⡀⠈⠙⠿⠄    ]],
                [[          ⢠⣿⣿⣿⠈  ⠡⠌⣻⣿⣿⣿⣿⣿⣿⣿⣛⣳⣤⣀⣀   ]],
                [[   ⢠⣧⣶⣥⡤⢄ ⣸⣿⣿⠘⠄ ⢀⣴⣿⣿⡿⠛⣿⣿⣧⠈⢿⠿⠟⠛⠻⠿⠄  ]],
                [[  ⣰⣿⣿⠛⠻⣿⣿⡦⢹⣿⣷   ⢊⣿⣿⡏  ⢸⣿⣿⡇ ⢀⣠⣄⣾⠄   ]],
                [[ ⣠⣿⠿⠛⠄⢀⣿⣿⣷⠘⢿⣿⣦⡀ ⢸⢿⣿⣿⣄ ⣸⣿⣿⡇⣪⣿⡿⠿⣿⣷⡄  ]],
                [[ ⠙⠃   ⣼⣿⡟  ⠈⠻⣿⣿⣦⣌⡇⠻⣿⣿⣷⣿⣿⣿ ⣿⣿⡇⠄⠛⠻⢷⣄ ]],
                [[      ⢻⣿⣿⣄   ⠈⠻⣿⣿⣿⣷⣿⣿⣿⣿⣿⡟ ⠫⢿⣿⡆     ]],
                [[       ⠻⣿⣿⣿⣿⣶⣶⣾⣿⣿⣿⣿⣿⣿⣿⣿⡟⢀⣀⣤⣾⡿⠃     ]],
            }

            -- Set menu
            dashboard.section.buttons.val = {
                dashboard.button("e", "  > New File", "<cmd>ene<CR>"),
                dashboard.button("SPC ee", "  > Toggle file explorer", "<cmd>NvimTreeToggle<CR>"),
                dashboard.button("SPC ff", " 󰱼 > Find File", "<cmd> FFFind<CR>"),
                dashboard.button("SPC wr", "󰁯  > Restore Session For Current Directory", "<cmd>SessionRestore<CR>"),
                dashboard.button("q", "  > Quit NVIM", "<cmd>qa<CR>"),
            }

            -- Send config to alpha
            alpha.setup(dashboard.opts)

            -- Disable folding on alpha buffer
            vim.cmd([[autocmd FileType alpha setlocal nofoldenable]])
        end,
    },
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        init = function()
            vim.o.timeout = true
            vim.o.timeoutlen = 500
        end,
        opts = {
            -- your configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
        },
    },
    {

        "ajbucci/ipynb.nvim",
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "neovim/nvim-lspconfig",
            -- "nvim-tree/nvim-web-devicons", -- optional, for language icons
            -- "folke/snacks.nvim", -- optional, for inline images
        },
        opts = {},
    },
})
