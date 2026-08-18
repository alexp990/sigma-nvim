return {

  -- 1. Disable NvChad's default nvim-tree
  {
    "nvim-tree/nvim-tree.lua",
    enabled = false,
  },
  { "wakatime/vim-wakatime", lazy = false },

  {
    "andymass/vim-matchup",
    event = "BufReadPost",
    init = function()
      -- `init` runs BEFORE the plugin loads, which is required for vim.g variables!
      vim.g.matchup_matchparen_offscreen = { method = "popup" }
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.matchup = {
        enable = true,
      }
    end,
  },
  -- Add this block inside your return table {}
  {
    "uga-rosa/ccc.nvim",
    ft = { "css", "html", "javascript", "typescript", "lua" }, -- Only load for these web/config files
    cmd = { "CccPick", "CccConvert", "CccHighlighterToggle" }, -- Or lazy load when you run the command
    config = function()
      local ccc = require "ccc"
      ccc.setup {
        -- Your custom configurations go here (optional)
        highlighter = {
          auto_enable = true,
          lsp = true,
        },
      }
    end,
  },
  -- 2. Add neo-tree and its dependencies
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- NvChad includes this, but it's good practice to list it
      "MunifTanjim/nui.nvim",
    },
    keys = {
      -- Map your preferred toggle key; NvChad defaults to <C-n> for the sidebar
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle NeoTree" },
    },
    config = function()
      require("neo-tree").setup {
        close_if_last_window = true,
        filesystem = {
          filtered_items = {
            visible = true, -- Shows hidden files by default if you prefer
          },
          follow_current_file = {
            enabled = true, -- Focuses active file in the tree
          },
        },
      }
    end,
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy", -- Forces it to load cleanly in the background right after startup
  },
  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "dstein64/vim-startuptime",
    -- lazy-load on a command
    cmd = "StartupTime",
    -- init is called during startup. Configuration for vim plugins typically should be set in an init function
    init = function()
      vim.g.startuptime_tries = 10
    end,
  },

  -- {
  --   "folke/persistence.nvim",
  --   event = "BufReadPre", -- This makes it load automatically right before reading a file
  --   opts = {
  --     -- options go here if you want to change defaults, otherwise leave empty
  --   },
  --   keys = {
  --     -- Shortcuts to quickly restore things
  --     {
  --       "<leader>qs",
  --       function()
  --         require("persistence").load()
  --       end,
  --       desc = "Restore Session for Current Directory",
  --     },
  --     {
  --       "<leader>qS",
  --       function()
  --         require("persistence").select()
  --       end,
  --       desc = "Select a Session to Restore",
  --     },
  --     {
  --       "<leader>ql",
  --       function()
  --         require("persistence").load { last = true }
  --       end,
  --       desc = "Restore Last Session",
  --     },
  --     {
  --       "<leader>qd",
  --       function()
  --         require("persistence").stop()
  --       end,
  --       desc = "Don't Save Current Session",
  --     },
  --   },
  -- }, -- Correctly closed persistence here!

  {
    "stevearc/dressing.nvim",
    opts = {},
  },

  {
    "shellRaining/hlchunk.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("hlchunk").setup {
        -- This handles the chunking curves around blocks (like your for loops)
        chunk = {
          enable = true,
          use_treesitter = true,
          style = {
            { fg = "#8094f4" }, -- The neon lavender/blue color for your active loop
            { fg = "#ff007c" }, -- An accent color if a loop has an error or mismatch
          },
          chars = {
            horizontal_line = "─",
            vertical_line = "│",
            left_top = "╭",
            left_bottom = "╰",
            right_arrow = "▶",
          },
        },
        -- This handles the smooth, animated indent lines for standard text indent tracking
        indent = {
          enable = true,
          use_treesitter = true,
          style = {
            "#2d3149", -- Subtle dark background line color when inactive
          },
        },
      }
    end,
  },
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- This makes it load automatically whenever you save a file
    opts = function()
      -- This links it directly to your custom conform.lua options file!
      return require "configs.conform"
    end,
  },
  {
    "NeogitOrg/neogit",
    lazy = true,
    dependencies = {
      -- Only one of these is needed.
      "sindrets/diffview.nvim", -- optional
      -- "esmuellert/codediff.nvim", -- optional

      -- For a custom log pager
      "m00qek/baleia.nvim", -- optional

      -- Only one of these is needed.
      "nvim-telescope/telescope.nvim", -- optional
      -- "ibhagwan/fzf-lua", -- optional
      -- "nvim-mini/mini.pick", -- optional
      -- "folke/snacks.nvim", -- optional
    },
    cmd = "Neogit",
    keys = {
      { "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" },
    },
  },
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    ---@type Flash.Config
    opts = {},
    keys = {
      {
        "s",
        mode = { "n", "x" },
        function()
          require("flash").jump()
        end,
        desc = "Flash",
      },
      {
        "S",
        mode = { "n" },
        function()
          require("flash").treesitter()
        end,
        desc = "Flash Treesitter",
      },
      {
        "r",
        mode = "o",
        function()
          require("flash").remote()
        end,
        desc = "Remote Flash",
      },
      {
        "R",
        mode = { "o", "x" },
        function()
          require("flash").treesitter_search()
        end,
        desc = "Treesitter Search",
      },
      {
        "<c-s>",
        mode = { "c" },
        function()
          require("flash").toggle()
        end,
        desc = "Toggle Flash Search",
      },
    },
  },
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      -- === MERGED SUGGESTED SETUP STARTS HERE ===
      lsp = {
        -- override markdown rendering so that cmp and other plugins use Treesitter
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true, -- requires hrsh7th/nvim-cmp
        },
        signature = {
          enabled = false,
        },
      },
      -- you can enable a preset for easier configuration
      presets = {
        bottom_search = true, -- use a classic bottom cmdline for search
        command_palette = true, -- position the cmdline and popupmenu together
        long_message_to_split = true, -- long messages will be sent to a split
        inc_rename = false, -- enables an input dialog for inc-rename.nvim
        lsp_doc_border = false, -- add a border to hover docs and signature help
      },
      -- === MERGED SUGGESTED SETUP ENDS HERE ===
    },
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
  },
  -- Find LuaSnip in lua/plugins/init.lua and update its config:
  {
    "L3MON4D3/LuaSnip",
    dependencies = { "rafamadriz/friendly-snippets" },
    config = function()
      -- Load default NvChad luasnip config first
      require "nvchad.configs.luasnip"

      local luasnip = require "luasnip"

      -- Tell LuaSnip that TSX files should also use HTML and JS snippets
      luasnip.filetype_extend("typescriptreact", { "html", "javascript" })

      -- Load vscode snippets (from friendly-snippets)
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },
  {
    "kylechui/nvim-surround",
    version = "^4.0.0", -- Use for stability; omit to use `main` branch for the latest features
    event = "VeryLazy",
    -- Optional: See `:h nvim-surround.configuration` and `:h nvim-surround.setup` for details
    -- config = function()
    --     require("nvim-surround").setup({
    --         -- Put your configuration here
    --     })
    -- end
  },
}
