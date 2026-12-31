return {
  { "folke/ts-comments.nvim", event = "VeryLazy", opts = {} },
  { "nvim-mini/mini.ai", event = "VeryLazy", opts = {} },
  { "nvim-mini/mini.pairs", event = "InsertEnter", opts = {} },
  {
    "nvim-mini/mini.surround",
    event = "VeryLazy",
    config = function()
      require("mini.surround").setup({
        mappings = {
          add = "ys", delete = "ds", replace = "cs",
          find = "", find_left = "", highlight = "", suffix_last = "", suffix_next = "",
        },
        search_method = "cover_or_next",
      })
      vim.keymap.del("x", "ys")
      vim.keymap.set("x", "S", ":<C-u>lua MiniSurround.add('visual')<CR>", { desc = "Surround selection" })
      vim.keymap.set("n", "yss", "ys_", { remap = true, desc = "Surround line" })
    end,
  },
  {
    "folke/flash.nvim",
    opts = {},
    keys = {
      { "s", function() require("flash").jump() end, mode = { "n", "x", "o" }, desc = "Flash jump" },
      { "<leader>st", function() require("flash").treesitter() end, desc = "Flash syntax selection" },
    },
  },
}
