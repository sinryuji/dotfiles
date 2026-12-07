-- vim.lsp.config("pyright", {
--   cmd = {
--     "docker",
--     "exec",
--     "-i",
--     "python-dev",
--     "pyright-langserver",
--     "--stdio",
--   },
--
--   before_init = function(params)
--     params.processId = vim.NIL
--   end,
--
--   filetypes = { "python" },
--
--   root_markers = {
--     "pyproject.toml",
--     ".git",
--   },
--
--   settings = {
--     python = {
--       analysis = {
--         typeCheckingMode = "basic",
--       },
--     },
--   },
-- })
--
-- vim.lsp.enable("pyright")

local is_mac = vim.uv.os_uname().sysname == "Darwin"

local cmd
if is_mac then
  -- 맥북: docker 컨테이너 안의 pyright 사용
  cmd = { "docker", "exec", "-i", "python-dev", "pyright-langserver", "--stdio" }
else
  -- 우분투: 호스트에 설치된 pyright 사용
  cmd = { "pyright-langserver", "--stdio" }
end

vim.lsp.config("pyright", {
  cmd = cmd,

  before_init = function(params)
    -- docker 안에서 돌릴 때만 호스트 PID가 의미 없으므로 nil 처리
    if is_mac then
      params.processId = vim.NIL
    end
  end,

  filetypes = { "python" },
  root_markers = { "pyproject.toml", ".git" },

  settings = {
    python = {
      analysis = {
        typeCheckingMode = "basic",
      },
    },
  },
})

vim.lsp.enable("pyright")
