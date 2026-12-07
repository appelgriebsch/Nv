return {
  -- ACP client, talks to Copilot CLI (`copilot --acp --stdio`)
  {
    "olimorris/codecompanion.nvim",
    cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    keys = {
      { "<leader>aa", "<cmd>CodeCompanionChat Toggle<cr>", desc = "AI Chat", mode = { "n", "v" } },
      { "<leader>ap", "<cmd>CodeCompanionActions<cr>", desc = "AI Actions", mode = { "n", "v" } },
      { "<leader>ad", "<cmd>CodeCompanionChat Add<cr>", desc = "AI Add Selection to Chat", mode = "v" },
    },
    opts = {
      interactions = {
        chat = { adapter = "copilot_acp" },
      },
    },
  },
}
