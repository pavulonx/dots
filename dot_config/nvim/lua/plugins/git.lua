return {
  "tpope/vim-fugitive",
  "jreybert/vimagit",
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      on_attach = function(buffer)
        local gs = require("gitsigns")
        local function map(key, action, desc, mode)
          vim.keymap.set(mode or "n", key, action, { buffer = buffer, desc = desc })
        end
        map("]h", function() gs.nav_hunk("next") end, "Next hunk")
        map("[h", function() gs.nav_hunk("prev") end, "Previous hunk")
        map("<leader>ghs", ":Gitsigns stage_hunk<cr>", "Stage hunk", { "n", "x" })
        map("<leader>ghr", ":Gitsigns reset_hunk<cr>", "Reset hunk", { "n", "x" })
        map("<leader>ghS", gs.stage_buffer, "Stage buffer")
        map("<leader>ghu", gs.undo_stage_hunk, "Undo stage hunk")
        map("<leader>ghR", gs.reset_buffer, "Reset buffer")
        map("<leader>ghp", gs.preview_hunk_inline, "Preview hunk")
        map("<leader>ghb", function() gs.blame_line({ full = true }) end, "Blame line")
        map("<leader>ghd", gs.diffthis, "Diff index")
        map("<leader>ghD", function() gs.diffthis("~") end, "Diff previous commit")
        map("ih", ":<C-u>Gitsigns select_hunk<cr>", "Select hunk", { "o", "x" })
      end,
    },
  },
}
