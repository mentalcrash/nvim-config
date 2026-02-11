-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Disable unused providers
-- lua/config/options.lua

-- 기본 에디터 동작
vim.opt.relativenumber = true -- 상대 줄번호 (Vim 모션에 필수!)
vim.opt.number = true -- 현재 줄은 절대 번호
vim.opt.scrolloff = 8 -- 커서 위아래 항상 8줄 여유
vim.opt.sidescrolloff = 8 -- 좌우도 여유
vim.opt.wrap = false -- 줄바꿈 하지 않음 (코드에선 이게 좋음)

-- 들여쓰기
vim.opt.tabstop = 4 -- 탭 = 4칸
vim.opt.shiftwidth = 4 -- 자동 들여쓰기 = 4칸
vim.opt.expandtab = true -- 탭 대신 스페이스 사용

-- 검색
vim.opt.ignorecase = true -- 검색 시 대소문자 무시
vim.opt.smartcase = true -- 대문자가 포함되면 대소문자 구분

-- 파일 저장 관련
vim.opt.swapfile = false -- swap 파일 비활성화
vim.opt.undofile = true -- 영구 undo 히스토리 (파일 닫았다 열어도 undo 가능!)
vim.opt.undodir = vim.fn.expand("~/.local/state/nvim/undo")

-- 성능
vim.opt.updatetime = 250 -- 반응 속도 (기본 4000ms → 250ms)
vim.opt.timeoutlen = 300 -- 키 시퀀스 대기 시간

-- UI
vim.opt.termguicolors = true -- True Color 활성화 (Ghostty 호환)
vim.opt.signcolumn = "yes" -- 항상 sign column 표시 (Git 변경, 에러 등)
vim.opt.cursorline = true -- 현재 줄 하이라이트
vim.opt.colorcolumn = "88" -- 88칸 가이드라인 (black 포매터 기준)

-- 클립보드 (시스템 클립보드와 연동)
vim.opt.clipboard = "unnamedplus" -- yank/paste가 시스템 클립보드 사
