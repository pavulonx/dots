return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
      { "<leader>cf", function() require("conform").format({ lsp_format = "fallback" }) end,
        mode = { "n", "x" }, desc = "Format" },
      { "<leader>uf", function()
        vim.g.autoformat = not vim.g.autoformat
        vim.notify("Format on save: " .. (vim.g.autoformat and "on" or "off"))
      end, desc = "Toggle format on save" },
    },
    opts = {
      formatters_by_ft = { lua = { "stylua" }, sh = { "shfmt" }, bash = { "shfmt" } },
      formatters = { shfmt = { prepend_args = { "-i", "2", "-bn", "-ci", "-sr" } } },
      format_on_save = function(buf)
        if vim.g.autoformat and vim.bo[buf].buftype == "" then
          return { timeout_ms = 3000, lsp_format = "fallback" }
        end
      end,
    },
  },
  {
    "mfussenegger/nvim-lint",
    ft = { "sh", "bash" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = { sh = { "shellcheck" }, bash = { "shellcheck" } }
      local function check()
        if vim.fn.executable("shellcheck") == 1 then lint.try_lint() end
      end
      vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost" }, {
        group = vim.api.nvim_create_augroup("ShellLint", { clear = true }),
        callback = check,
      })
      check()
    end,
  },
}
