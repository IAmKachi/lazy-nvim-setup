local server = {
	"clangd",
	"rust_analyzer",
    "pyright"
}

vim.lsp.config("clangd", {
	cmd = { "clangd" }
})

local function on_attach(args)
	local client = vim.lsp.get_client_by_id(args.data.client_id)

	if client == nil then
		vim.notify_once("couldn't find lsp")
		return
	end

	local bufnr = args.buffer

	local function opt(desc)
		return { desc = desc, buffer = bufnr }
	end

	local map = vim.keymap.set

	if client:supports_method "textDocument/completion" then
		vim.lsp.completion.enable(true, client.id, bufnr, { autotrigger = true })
	end
	
	-- Allows to enable or disable inlayHints
	if client:supports_method "textDocument/inlayHint" then
		map("n", "griH", function()
			vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
		end, opt("Toggle inlay hints"))
	end
end

-- run the on_attach function s soon as a language server attaches to a buffer
vim.api.nvim_create_autocmd("LspAttach", {
	callback = on_attach,
})

-- enable all language servers
vim.lsp.enable(server)
