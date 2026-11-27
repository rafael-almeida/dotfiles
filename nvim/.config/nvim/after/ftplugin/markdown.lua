-- A filetype change affects the buffer in every split that shows it.
for _, win in ipairs(vim.fn.win_findbuf(vim.api.nvim_get_current_buf())) do
  local opt = vim.wo[win][0]

  -- Wrap long prose at word boundaries and keep wrapped lines aligned with their indentation.
  opt.wrap = true
  opt.linebreak = true
  opt.breakindent = true

  -- Check spelling by default. Use zg to add a word to the dictionary and z= for suggestions.
  opt.spell = true

  -- Fold sections and code blocks with Treesitter, but open files fully unfolded.
  opt.foldmethod = "expr"
  opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
  opt.foldlevel = 99

  -- Prose wraps, so the global column guides only add noise.
  opt.colorcolumn = ""
end

-- Press gO (built in) to show the heading outline in the location list.
vim.keymap.set("n", "<leader>ci", function()
  Snacks.image.hover()
end, { buffer = true, desc = "Preview image or Mermaid diagram" })

-- Add the separator only after existing commands; a leading | would run an empty command.
local undo = vim.b.undo_ftplugin
vim.b.undo_ftplugin = (undo and undo ~= "" and undo .. "|" or "")
  .. "for win in win_findbuf(bufnr())"
  .. "|call win_execute(win, 'setlocal wrap< linebreak< breakindent< spell< foldmethod< foldexpr< foldlevel< colorcolumn<')"
  .. "|endfor"
  .. "|silent! nunmap <buffer> <leader>ci"
