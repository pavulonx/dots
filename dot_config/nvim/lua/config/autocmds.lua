local group = vim.api.nvim_create_augroup("PersonalEditor", { clear = true })
vim.api.nvim_create_autocmd("BufReadPost", {
  group = group,
  callback = function(ev)
    if vim.bo[ev.buf].buftype ~= "" or ev.file:match("COMMIT_EDITMSG$") then return end
    local pos = vim.api.nvim_buf_get_mark(ev.buf, '"')
    if pos[1] > 1 and pos[1] <= vim.api.nvim_buf_line_count(ev.buf) then
      vim.api.nvim_win_set_cursor(0, pos)
    end
  end,
})

-- In prose, trailing spaces may be intentional line breaks.
local prose = { markdown = true, vimwiki = true, text = true, gitcommit = true, mail = true }
vim.api.nvim_create_autocmd("BufWritePre", {
  group = group,
  callback = function(ev)
    local bo = vim.bo[ev.buf]
    if bo.buftype ~= "" or not bo.modifiable or bo.binary or bo.filetype == ""
      or bo.filetype == "bigfile" or prose[bo.filetype] or ev.file:match("%.md%.tmpl$") then return end
    local view = vim.fn.winsaveview()
    vim.cmd([[silent keepjumps keeppatterns %s/\s\+$//e]])
    vim.cmd([[silent keepjumps keeppatterns %s/\n\+\%$//e]])
    vim.fn.winrestview(view)
  end,
})

vim.api.nvim_create_autocmd("BufWritePost", {
  group = group,
  pattern = vim.fn.expand("~/.local/share/chezmoi/*"),
  callback = function(ev)
    local result = vim.system({ "chezmoi", "apply", "--source-path", ev.file }, { text = true }):wait()
    if result.code ~= 0 then vim.notify(result.stderr, vim.log.levels.ERROR) end
  end,
})

if vim.wo.diff then vim.cmd("highlight! link DiffText MatchParen") end
