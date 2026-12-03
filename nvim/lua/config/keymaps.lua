vim.keymap.set("n", "<leader>e", "<cmd>Ex<CR>", { desc = "Open File Explorer" }) -- Open Netrw Explorer

-- vim.keymap.set("n", "<C-s>", "<cmd>w<CR>", {desc = "Save current buffer"})
-- vim.keymap.set("i", "<C-s>", "<esc><cmd>w<CR>", {desc = "Save current buffer"})
-- vim.keymap.set("i", "<C-k>", vim.lsp.buf.signature_help, {desc = "Open signature_help"})

vim.keymap.set({ "n", "x" }, "<leader>c", '"+', { desc = "System clipboard register (+)" })
vim.keymap.set({ "n", "x" }, "<leader>_", '"_', { desc = "Blackhole register (_)" })
vim.keymap.set({ "n", "x" }, "<leader>q", '"_', { desc = "Blackhole register (_)" })

vim.keymap.set("n", "<leader>bd", "<cmd>bp | bd #<CR>", { desc = "Delete Current buffer" })

vim.keymap.set("n", "<leader><Tab>", "<cmd>bnext<CR>", { desc = "Next Buffer" })

vim.keymap.set("n", "<leader>bo", function()
	local current = vim.api.nvim_get_current_buf()
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if
			buf ~= current
			and vim.bo[buf].buflisted
			and vim.bo[buf].buftype ~= "terminal"
			and not vim.bo[buf].modified
		then
			vim.api.nvim_buf_delete(buf, {})
		end
	end
end, { desc = "Close all buffers except current" })

vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

vim.keymap.set("n", "<leader>tn", "<cmd>tabnew<CR>", { desc = "Open new tab" })

vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Open language definition" })

vim.keymap.set("n", "<leader>ld", ":lcd %:p:h<CR>:pwd<CR>", {
	desc = "Set cwd to current directory",
})

vim.keymap.set({ "x" }, "<leader>p", '"_dP', { desc = "Paste without overwriting the default register" })


vim.keymap.set("n", "K", function()
  vim.lsp.buf.hover({ border = "single" })
end, { desc = "LSP Hover Documentation" })
