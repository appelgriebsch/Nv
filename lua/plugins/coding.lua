return {
  -- extend auto completion
  {
    "saghen/blink.cmp",
    opts = {
      keymap = {
        ["<C-j>"] = { "select_next", "fallback" },
        ["<C-k>"] = { "select_prev", "fallback" },
      },
    },
  },

  -- treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, {
          "comment",
          "diff",
          "dockerfile",
          "dot",
          "git_rebase",
          "gitattributes",
          "gitcommit",
          "gitignore",
          "graphql",
          "hcl",
          "http",
          "jq",
          "just",
          "make",
          "mermaid",
          "sql"
        })
      end
    end
  },

  -- use copilot binary instead of nodejs script
  {
    "zbirenbaum/copilot.lua",
    optional = true,
    opts = {
      server = {
        type = "binary"
      }
    }
  },
}