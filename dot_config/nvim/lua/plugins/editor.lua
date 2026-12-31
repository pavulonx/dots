return {
  {
    "alker0/chezmoi.vim",
    init = function() vim.g["chezmoi#use_tmp_buffer"] = true end,
  },
  {
    "vimwiki/vimwiki",
    init = function()
      -- Keep ordinary Markdown files out of temporary wikis.
      vim.g.vimwiki_global_ext = 0
    end,
  },
  {
    "MagicDuck/grug-far.nvim",
    opts = {},
    cmd = { "GrugFar", "GrugFarWithin" },
    keys = {
      { "<leader>sr", "<cmd>GrugFar<cr>", desc = "Replace in files" },
    },
  },
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Document diagnostics" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle<cr>", desc = "Workspace diagnostics" },
      { "<leader>xL", "<cmd>Trouble loclist toggle<cr>", desc = "Location list" },
      { "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix list" },
    },
  },
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    opts = {},
    keys = {
      { "<leader>qs", function() require("persistence").load() end, desc = "Restore session" },
      { "<leader>qS", function() require("persistence").select() end, desc = "Select session" },
      { "<leader>ql", function() require("persistence").load({ last = true }) end, desc = "Last session" },
      { "<leader>qd", function() require("persistence").stop() end, desc = "Skip saving session" },
    },
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>b", group = "Buffers" },
        { "<leader>c", group = "Code" },
        { "<leader>f", group = "Files" },
        { "<leader>g", group = "Git" },
        { "<leader>gh", group = "Hunks" },
        { "<leader>q", group = "Sessions" },
        { "<leader>s", group = "Search" },
        { "<leader>t", group = "Tabs" },
        { "<leader>u", group = "UI" },
        { "<leader>v", group = "LSP" },
        { "<leader>x", group = "Diagnostics" },
      },
    },
  },
}
