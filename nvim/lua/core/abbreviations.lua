vim.keymap.set('ia', 'bmat', '\\begin{bmatrix} \\end{bmatrix}<Esc>F\\hi', {
  desc = 'LaTeX brackets matrix',
})


vim.keymap.set('ia', 'case', '\\begin{cases} \\end{cases}<Esc>F\\hi', {
  desc = 'LaTeX system of equations',
})

local latex_group = vim.api.nvim_create_augroup('LatexAutoPairs', { clear = true })

vim.api.nvim_create_autocmd('FileType', {
  group = latex_group,
  pattern = { 'tex', 'plaintex', 'markdown' },
  callback = function(event)
    local opts = { buffer = event.buf, expr = true }

    vim.keymap.set('i', '<Space>', function()
      local line = vim.api.nvim_get_current_line()
      local col = vim.api.nvim_win_get_cursor(0)[2]
      
      -- 커서 바로 앞의 텍스트만 잘라내어 확인
      local before = line:sub(1, col)

      -- '$$' 뒤에 스페이스를 눌렀을 때 (앞에 다른 '$'가 더 붙어있는지 확인)
      if before:match('%$%$$') and not before:match('%$%$%$$') then
        return '  $$<Left><Left><Left>'
      -- '$' 하나 뒤에 스페이스를 눌렀을 때
      elseif before:match('%$$') and not before:match('%$%$$') then
        return '  $<Left><Left>'
      end

      -- 그 외의 경우에는 평소처럼 일반 스페이스바 입력
      return '<Space>'
    end, opts)
  end,
})
