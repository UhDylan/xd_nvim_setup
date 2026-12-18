return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "stevearc/oil.nvim",
    ---@module 'oil'
    opts = {},
    -- Optional dependencies
    -- dependencies = { { "nvim-mini/mini.icons", opts = {} } },
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
    -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
    lazy = false,
  },

  {
    "yetone/avante.nvim",
    event = "VeryLazy",
    version = false,
    build = vim.fn.has "win32" ~= 0
        and 'pwsh -NoProfile -Command "cargo build --release --workspace; $r = "$env:LOCALAPPDATA\\nvim-data\\lazy-rocks\\avante.nvim\\lib\\lua\\5.1"; New-Item -ItemType Directory -Force -Path build, $r | Out-Null; Copy-Item target\\release\\avante_*.dll build\\ -Force; Copy-Item target\\release\\avante_*.dll $r -Force"'
      or "make",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
      {
        "ColinKennedy/mega.cmdparse",
        dependencies = { "ColinKennedy/mega.logging" },
      },
      {
        "MeanderingProgrammer/render-markdown.nvim",
        opts = { file_types = { "markdown", "Avante" } },
        ft = { "markdown", "Avante" },
      },
    },
    opts = function(_, opts)
      opts.provider = "gemini"
      opts.providers = opts.providers or {}
      opts.providers.gemini = vim.tbl_deep_extend("force", opts.providers.gemini or {}, {
        model = "gemini-4-neon",
        api_key = "GEMINI_API_KEY",
        timeout = 30000,
        extra_request_body = {
          generationConfig = {
            temperature = 0.2,
          },
        },
      })
      opts.behaviour = vim.tbl_deep_extend("force", opts.behaviour or {}, {
        auto_suggestions = false, -- Keep false so minuet-ai handles ghost text
      })
    end,
  },

  -- {
  --   "milanglacier/minuet-ai.nvim",
  --   event = "InsertEnter",
  --   opts = {
  --     provider = "gemini",
  --     n_completions = 1,
  --     throttle = 1000,
  --     debounce = 400,
  --     provider_options = {
  --       gemini = {
  --         model = "gemini-3.5-flash-lite",
  --         stream = true,
  --         api_key = "GEMINI_API_KEY",
  --         optional = {
  --           generationConfig = {
  --             maxOutputTokens = 256,
  --             temperature = 0.2,
  --           },
  --         },
  --       },
  --     },
  --     virtualtext = {
  --       auto_trigger_ft = { "*" },
  --       keymap = {
  --         accept = "<C-TAB>",
  --         accept_line = "<A-l>",
  --         prev = "<A-[>",
  --         next = "<A-]>",
  --         dismiss = "<A-e>",
  --       },
  --     },
  --   },
  -- },
  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "vimdoc",
        "html",
        "css",
        "rust",
      },
    },
  },
}
