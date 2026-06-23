return {
  "coder/claudecode.nvim",
  version = false, -- 릴리스 태그(v0.3.0)가 오래됨 → main HEAD 추적
  event = "VeryLazy", -- 시작 직후 로드해 WebSocket 서버를 띄움(외부 CLI가 /ide로 붙음)
  dependencies = { "folke/snacks.nvim" },
  opts = {
    terminal = { provider = "none" }, -- CC는 tmux 패널 유지, nvim은 다리만 얹음
  },
  keys = {
    { "<leader>a", nil, desc = "AI/Claude Code" },
    { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "선택 영역 보내기" },
    { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "현재 파일 컨텍스트 추가" },
    { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "diff 수락" },
    { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "diff 거절" },
    { "<leader>ax", "<cmd>ClaudeCodeStatus<cr>", desc = "연결 상태" },
  },
}
