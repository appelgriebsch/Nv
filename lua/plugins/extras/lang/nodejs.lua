return {
  -- package.json version info
  {
    "vuki656/package-info.nvim",
    event = { "BufRead package.json" },
    opts = {}
  },

  -- npm package name/version completion in package.json
  {
    "saghen/blink.cmp",
    dependencies = { "alexandre-abrioux/blink-cmp-npm.nvim" },
    opts = function(_, opts)
      opts.sources = opts.sources or {}
      opts.sources.default = opts.sources.default or {}
      table.insert(opts.sources.default, "npm")
      opts.sources.providers = opts.sources.providers or {}
      opts.sources.providers.npm = {
        name = "npm",
        module = "blink-cmp-npm",
        async = true,
        score_offset = 100,
        enabled = function() return vim.fn.expand("%:t") == "package.json" end,
      }
    end,
  },

  -- add nodejs specific modules to treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "css", "html", "javascript", "jsdoc", "scss" })
    end,
  },

  -- correctly setup mason lsp extensions
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed,
        { "css-lsp", "eslint-lsp", "html-lsp", "standardjs", "stylelint-language-server" })
    end,
  },

  -- import additional language modules from upstream
  { import = "lazyvim.plugins.extras.lang.json" },
  { import = "lazyvim.plugins.extras.lang.typescript.oxc" }

}