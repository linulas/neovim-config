-- vim:foldmethod=marker

return {
  -- lsp {{{
  {
    "neovim/nvim-lspconfig",
    event = "VeryLazy",
    config = function()
      require("configs.lspconfig").init()
    end,
  },

  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      {
        -- snippet plugin
        "L3MON4D3/LuaSnip",
        dependencies = "rafamadriz/friendly-snippets",
        opts = { history = true, updateevents = "TextChanged,TextChangedI" },
        config = function(_, opts)
          require("configs.luasnip").init(opts)
        end,
      },

      -- cmp sources plugins
      {
        "saadparwaiz1/cmp_luasnip",
        "hrsh7th/cmp-nvim-lua",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/nvim-cmp",
        "hrsh7th/cmp-cmdline",
      },
    },
    config = function()
      require("configs.cmp").init()
    end,
  },

  {
    "folke/lazydev.nvim",
    ft = "lua", -- only load on lua files
    opts = {
      library = {
        -- Load luvit types when the `vim.uv` word is found
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },

  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    config = function()
      require("configs.conform").init()
    end,
  },

  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    dependencies = "nvim-tree/nvim-web-devicons",
    cond = vim.env.CONFIGURATION_TYPE ~= "minimal",
    config = function()
      require("trouble").setup {}
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TSInstall", "TSBufEnable", "TSBufDisable", "TSModuleInfo" },
    build = ":TSUpdate",
    branch = "main",
    config = function()
      require("configs.treesitter").init()
    end,
  },
  -- }}}

  -- git {{{
  {
    "lewis6991/gitsigns.nvim",
    event = "User FilePost",
    config = function()
      require("gitsigns").setup()
    end,
  },

  {
    "kdheepak/lazygit.nvim",
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
  },

  {
    "sindrets/diffview.nvim",
    cond = vim.env.CONFIGURATION_TYPE ~= "minimal",
    cmd = "DiffviewOpen",
  },
  -- }}}

  -- utilities {{{
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-lua/plenary.nvim",
    },
    cmd = "Telescope",
    config = function()
      require("configs.telescope").init()
    end,
  },

  {
    "williamboman/mason.nvim",
    cmd = { "Mason", "MasonInstall", "MasonInstallAll", "MasonUpdate" },
    cond = vim.env.ENABLE_PLUGIN_MASON == "true",
    config = function()
      require("configs.mason").init()
    end,
  },

  {
    "folke/todo-comments.nvim",
    cmd = { "TodoTelescope", "TodoTelescope" },
    cond = vim.env.CONFIGURATION_TYPE ~= "minimal",
    dependencies = "nvim-lua/plenary.nvim",
    opts = require "configs.todo_comments",
  },

  {
    "smoka7/hop.nvim",
    cmd = { "HopWord", "HopChar1CurrentLine" },
    cond = vim.env.CONFIGURATION_TYPE ~= "minimal",
    config = function()
      -- you can configure Hop the way you like here; see :h hop-config
      require("hop").setup { keys = "etovxqpdygfblzhckisuran" }
    end,
  },

  {
    "NvChad/nvterm",
    config = function()
      require("configs.nvterm").init()
    end,
  },

  {
    "numToStr/Comment.nvim",
    keys = {
      { "gcc", mode = "n", desc = "comment toggle current line" },
      { "gc", mode = { "n", "o" }, desc = "comment toggle linewise" },
      { "gc", mode = "x", desc = "comment toggle linewise (visual)" },
      { "gbc", mode = "n", desc = "comment toggle current block" },
      { "gb", mode = { "n", "o" }, desc = "comment toggle blockwise" },
      { "gb", mode = "x", desc = "comment toggle blockwise (visual)" },
    },
    config = function()
      ---@diagnostic disable-next-line: missing-fields
      require("Comment").setup {
        -- Comment.nvim's treesitter integration crashes on nvim >= 0.12 when
        -- the buffer has no parser (e.g. env files); returning a commentstring
        -- from pre_hook skips that code path
        pre_hook = function()
          local ok, parser = pcall(vim.treesitter.get_parser, 0)
          if not ok or parser == nil then
            return vim.bo.commentstring
          end ---@diagnostic disable-line: missing-return
        end,
      }
    end,
  },

  {
    "kylechui/nvim-surround",
    lazy = false,
    config = function()
      require("nvim-surround").setup {}
    end,
  },
  -- }}}

  -- UI {{{
  {
    "Mofiqul/dracula.nvim",
    lazy = false,
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      vim.cmd [[colorscheme dracula]]
    end,
  },

  {
    "folke/which-key.nvim",
    keys = { "<leader>", "<c-r>", "<c-w>", '"', "'", "`", "c", "v", "g" },
    cmd = "WhichKey",
    config = function()
      require("which-key").setup()
    end,
  },

  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cond = vim.env.CONFIGURATION_TYPE ~= "minimal",
    event = "VeryLazy",
    config = function()
      require("configs.lualine").init()
    end,
  },

  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeToggle", "NvimTreeFocus" },
    cond = vim.env.CONFIGURATION_TYPE ~= "minimal",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("configs.nvimtree").init()
    end,
  },

  {
    "j-hui/fidget.nvim",
    event = "VeryLazy",
    cond = vim.env.CONFIGURATION_TYPE ~= "minimal",
    config = function()
      require("fidget").setup {}
    end,
  },

  {
    "norcalli/nvim-colorizer.lua",
    cond = vim.env.CONFIGURATION_TYPE ~= "minimal",
    cmd = "ColorizerToggle",
  },

  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    dependencies = {
      { "juansalvatore/git-dashboard-nvim", dependencies = { "nvim-lua/plenary.nvim" } },
    },
    opts = function()
      return require("configs.dashboard").opts()
    end,
  },
  -- }}}

  -- AI {{{
  {
    "zbirenbaum/copilot.lua",
    cond = vim.env.CONFIGURATION_TYPE ~= "minimal",
    cmd = "Copilot",
    event = "InsertEnter",
    opts = {
      suggestion = {
        auto_trigger = true,
        keymap = {
          accept = "<Tab>",
        },
      },
      panel = { enabled = false },
    },
  },
  {
    "olimorris/codecompanion.nvim",
    opts = {},
    cond = vim.env.CONFIGURATION_TYPE ~= "minimal",
    cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("configs.codecompanion").init()
    end,
  },
  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    config = true,
    keys = {
      { "<leader>a", nil, desc = "AI/Claude Code" },
      { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
      { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
      { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
      { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
      { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
      { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
      { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
      {
        "<leader>as",
        "<cmd>ClaudeCodeTreeAdd<cr>",
        desc = "Add file",
        ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
      },
      -- Diff management
      { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
      { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
    },
  },
  -- }}}

  -- debug {{{
  {
    "mfussenegger/nvim-dap",
    event = "BufReadPre",
    module = { "dap" },
    cond = vim.env.ENABLE_PLUGIN_DAP == "true",
    dependencies = {
      "theHamsta/nvim-dap-virtual-text",
      "rcarriga/nvim-dap-ui",
      "nvim-telescope/telescope-dap.nvim",
      "nvim-neotest/nvim-nio",
      { "leoluz/nvim-dap-go", module = "dap-go" },
    },
    config = function()
      require("configs.dap").init()
    end,
  },
  -- }}}

  -- notes {{{
  {
    "JellyApple102/flote.nvim",
    cmd = "Flote",
    cond = vim.env.CONFIGURATION_TYPE ~= "minimal",
    config = function()
      require("configs.flote").init()
    end,
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" },
    ft = "markdown",
    opts = {},
  },
  {
    "epwalsh/obsidian.nvim",
    ft = "markdown",
    cond = vim.env.ENABLE_PLUGIN_OBSIDIAN == "true",
    cmd = {
      "ObsidianQuickSwitch",
      "ObsidianOpen",
      "ObsidianBacklinks",
      "ObsidianTags",
      "ObsidianSearch",
      "ObsidianTemplate",
    },
    dependencies = {
      -- Required.
      "nvim-lua/plenary.nvim",
      -- Optional
      "hrsh7th/nvim-cmp",
      "nvim-telescope/telescope.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("configs.obsidian").init()
    end,
  },
}
