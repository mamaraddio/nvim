-- lsp
vim.lsp.enable({ "lua_ls" })
vim.diagnostic.config({
  virtual_text = { prefix = "●" },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
      -- (Opzionale) Forza l'apertura manuale del menu di completamento con Ctrl+Spazio
      vim.keymap.set("i", "<C-Space>", bind(vim.lsp.completion.get), {
        buffer = ev.buf,
        desc = "LSP: Trigger completion",
      })
    end
    -- 2. KEYMAP LSP SPECIFICI
    vim.keymap.set("n", "gd", bind(vim.lsp.buf.definition), {
      buffer = ev.buf,
      desc = "LSP: Go to definition",
    })

    if client and client:supports_method("textDocument/formatting") then
      vim.keymap.set("n", "<leader>lf", bind(vim.lsp.buf.format, { async = true }), {
        buffer = ev.buf,
        desc = "LSP: Format buffer",
      })

      vim.api.nvim_create_autocmd("BufWritePre", {
        group = vim.api.nvim_create_augroup("LuaLsAutoFormat_" .. ev.buf, { clear = true }),
        buffer = ev.buf,
        callback = bind(vim.lsp.buf.format, { bufnr = ev.buf, id = client.id, async = false }),
      })
    end
  end,
})
