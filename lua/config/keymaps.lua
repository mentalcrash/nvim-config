-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- lua/config/keymaps.lua
local map = vim.keymap.set

-- 더 편한 ESC (jk를 빠르게 연타하면 Normal 모드로)
map("i", "jk", "<Esc>", { desc = "Exit Insert Mode" })

-- 저장 단축키
map("n", "<C-s>", "<cmd>w<cr>", { desc = "Save File" })
map("i", "<C-s>", "<Esc><cmd>w<cr>", { desc = "Save File" })

-- 분할 창 이동 (Ctrl + hjkl)
-- LazyVim에 이미 있지만 tmux와 통합하려면 아래 플러그인 추천
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window" })

-- 줄 이동 (Alt + j/k 로 줄을 위아래로 옮기기)
map("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Move Line Down" })
map("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Move Line Up" })
map("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move Selection Down" })
map("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move Selection Up" })

-- 검색 후 화면 가운데 유지
map("n", "n", "nzzzv", { desc = "Next Search Result (centered)" })
map("n", "N", "Nzzzv", { desc = "Previous Search Result (centered)" })

-- 비주얼 모드에서 붙여넣기해도 레지스터 유지
map("v", "p", '"_dP', { desc = "Paste without overwriting register" })

-- 빠른 터미널 열기
map("n", "<leader>tt", "<cmd>terminal<cr>", { desc = "Open Terminal" })
