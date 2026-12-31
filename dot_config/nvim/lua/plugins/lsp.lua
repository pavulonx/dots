return {
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
      "saghen/blink.cmp",
    },
    config = function()
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("PersonalLsp", { clear = true }),
        callback = function(ev)
          local buf = vim.lsp.buf
          local function map(key, action, desc)
            vim.keymap.set("n", key, action, { buffer = ev.buf, desc = desc })
          end
          map("gd", buf.definition, "Go to definition")
          map("K", buf.hover, "Hover documentation")
          map("<leader>ca", buf.code_action, "Code action")
          map("<leader>cr", buf.rename, "Rename symbol")
          map("<leader>vws", buf.workspace_symbol, "Workspace symbol")
          map("<leader>vd", vim.diagnostic.open_float, "Show diagnostics")
          map("<leader>vca", buf.code_action, "Code action")
          map("<leader>vcr", vim.lsp.codelens.refresh, "Refresh code lenses")
          map("<leader>vcc", vim.lsp.codelens.run, "Run code lens")
          map("<leader>vrr", buf.references, "References")
          map("<leader>vrn", buf.rename, "Rename symbol")
          vim.keymap.set("i", "<C-h>", buf.signature_help, { buffer = ev.buf, desc = "Signature help" })
        end,
      })
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls" },
        automatic_enable = { exclude = { "stylua" } }, -- Conform handles formatting.
      })
      if vim.fn.executable("haskell-language-server-wrapper") == 1 then
        vim.lsp.enable("hls")
      end
    end,
  },
}
