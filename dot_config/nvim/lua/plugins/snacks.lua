local function root()
  return vim.fs.root(0, ".git") or vim.fs.root(0, { "package.json", "Cargo.toml", "go.mod", "pyproject.toml" })
    or vim.fn.getcwd()
end

local function pick(source, project)
  return function()
    Snacks.picker[source]({ cwd = project and root() or vim.fn.getcwd() })
  end
end

return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      bigfile = { enabled = true },
      explorer = { enabled = true },
      notifier = { enabled = true },
      picker = { enabled = true },
      words = { enabled = true },
    },
    keys = {
      { "<leader><space>", pick("files", true), desc = "Project files" },
      { "<leader>ff", pick("files", true), desc = "Find project files" },
      { "<leader>fF", pick("files"), desc = "Find files in cwd" },
      { "<leader>fg", pick("grep", true), desc = "Grep project" },
      { "<leader>fG", pick("git_files", true), desc = "Git files" },
      { "<leader>fb", pick("buffers"), desc = "Buffers" },
      { "<leader>fh", pick("help"), desc = "Help" },
      { "<leader>fr", pick("recent"), desc = "Recent files" },
      { "<leader>,", pick("buffers"), desc = "Switch buffer" },
      { "<leader>/", pick("grep", true), desc = "Grep project" },
      { "<leader>:", pick("command_history"), desc = "Command history" },
      { "<leader>e", function() Snacks.explorer({ cwd = root() }) end, desc = "Project explorer" },
      { "<leader>n", function() Snacks.explorer() end, desc = "Explorer in cwd" },
      { "<leader>ng", pick("git_status", true), desc = "Git status" },
      { "<leader>nb", pick("buffers"), desc = "Buffers" },
      { "<leader>gc", pick("git_log", true), desc = "Commits" },
      { "<leader>gs", pick("git_status", true), desc = "Git status" },
      { "<leader>gg", function() Snacks.lazygit({ cwd = root() }) end, desc = "Lazygit" },
      { '<leader>s"', pick("registers"), desc = "Registers" },
      { "<leader>sa", pick("autocmds"), desc = "Autocommands" },
      { "<leader>sb", pick("lines"), desc = "Buffer lines" },
      { "<leader>sc", pick("command_history"), desc = "Command history" },
      { "<leader>sC", pick("commands"), desc = "Commands" },
      { "<leader>sd", pick("diagnostics_buffer"), desc = "Document diagnostics" },
      { "<leader>sD", pick("diagnostics"), desc = "Workspace diagnostics" },
      { "<leader>sg", pick("grep", true), desc = "Grep project" },
      { "<leader>sG", pick("grep"), desc = "Grep in cwd" },
      { "<leader>sh", pick("help"), desc = "Help" },
      { "<leader>sH", pick("highlights"), desc = "Highlights" },
      { "<leader>sk", pick("keymaps"), desc = "Keymaps" },
      { "<leader>sM", pick("man"), desc = "Manual pages" },
      { "<leader>sm", pick("marks"), desc = "Marks" },
      { "<leader>so", "<cmd>options<cr>", desc = "Options" },
      { "<leader>sR", function() Snacks.picker.resume() end, desc = "Resume search" },
      { "<leader>sw", pick("grep_word", true), mode = { "n", "x" }, desc = "Grep word or selection" },
      { "<leader>ss", pick("lsp_symbols"), desc = "Document symbols" },
      { "<leader>sS", pick("lsp_workspace_symbols"), desc = "Workspace symbols" },
      { "<leader>uC", pick("colorschemes"), desc = "Colorschemes" },
      { "<leader>un", function() Snacks.notifier.show_history() end, desc = "Notification history" },
      { "<leader>uz", function() Snacks.zen() end, desc = "Zen mode" },
      { "<leader>bd", function() Snacks.bufdelete() end, desc = "Delete buffer" },
      { "<leader>bD", function() Snacks.bufdelete({ force = true }) end, desc = "Force delete buffer" },
      { "<leader>cR", function() Snacks.rename.rename_file() end, desc = "Rename file" },
      { "<C-/>", function() Snacks.terminal() end, desc = "Toggle terminal" },
      { "]]", function() Snacks.words.jump(1) end, desc = "Next reference" },
      { "[[", function() Snacks.words.jump(-1) end, desc = "Previous reference" },
    },
  },
}
