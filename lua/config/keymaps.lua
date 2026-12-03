vim.keymap.set("n", "<leader>w", bind(vim.cmd.write), { silent = true, desc = "Save current buffer" })
vim.keymap.set("n", "<leader>W", bind(vim.cmd.write, "++p"), { silent = true, desc = "Save buffer, create direction if needed" })
vim.keymap.set("n", "<leader>q", bind(vim.cmd.quit), { silent = true, desc = "Quit current window" })
vim.keymap.set("n", "<leader>Q", bind(vim.cmd.quit, { bang = true }), { silent = true, desc = "Force quit window" })
vim.keymap.set("n", "<leader>x", bind(vim.cmd.exit), { silent = true, desc = "Save buffer and quit window" })
vim.keymap.set("n", "U", counted_cmd("<C-r>"), { expr = true, desc = "Redo" })                                             -- Bind U to built-in redo with counts
vim.keymap.set("n", "<C-r>", "<Nop>", { silent = true, desc = "Disable redo" })                                            -- Disable Ctrl+R for redo
vim.keymap.set("n", "<leader>bd", bind(vim.api.nvim_buf_delete, 0, { force = false }), { desc = "Delete current buffer" }) -- Chiudi il buffer corrente mantenendo intatto il layout delle finestre (split)

-- Naviga rapidamente tra i buffer aperti (Shift + RightArrow / Shift + LeftArrow)
vim.keymap.set("n", "<S-Right>", bind(vim.cmd.bprevious), { desc = "Previous buffer" })
vim.keymap.set("n", "<S-Left>", bind(vim.cmd.bnext), { desc = "Next buffer" })


vim.keymap.set({ "n", "x", "o" }, "gh", bind("0"), { desc = "Go to start of line" })
vim.keymap.set({ "n", "x", "o" }, "gl", bind("$"), { desc = "Go to end of line" })

-- Uscita rapida dalla modalità Terminal
vim.keymap.set("t", "<Esc><Esc>", bind([[<C-\><C-n>]]), { desc = "Exit terminal mode" })

-- Aggiungi riga vuota sopra o sotto senza entrare in Insert mode
vim.keymap.set("n", "<leader>O", bind("O<Esc>"), { desc = "Insert blank line above" })
vim.keymap.set("n", "<leader>o", bind("o<Esc>"), { desc = "Insert blank line below" })

vim.keymap.set("n", "<leader>sv", bind(vim.cmd.vsplit), { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>sh", bind(vim.cmd.split), { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>se", bind("<C-w>="), { desc = "Make split windows equal size" })
vim.keymap.set("n", "<leader>sx", bind(vim.cmd.close), { desc = "Close current split" })

-- Swap between split buffers (windows)
vim.keymap.set("n", "<C-h>", bind(vim.cmd.wincmd, "h"), { silent = true, desc = "Move to left split" })
vim.keymap.set("n", "<C-j>", bind(vim.cmd.wincmd, "j"), { silent = true, desc = "Move to below split" })
vim.keymap.set("n", "<C-k>", bind(vim.cmd.wincmd, "k"), { silent = true, desc = "Move to above split" })
vim.keymap.set("n", "<C-l>", bind(vim.cmd.wincmd, "l"), { silent = true, desc = "Move to right split" })

vim.keymap.set("n", "<C-Up>", bind(vim.cmd.resize, "+2"), { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", bind(vim.cmd.resize, "-2"), { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", bind(vim.cmd.resize, { "-2", mods = { vertical = true } }), { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", bind(vim.cmd.resize, { "+2", mods = { vertical = true } }), { desc = "Increase window width" })

vim.keymap.set({ "n", "v" }, "<A-j>", bind(move_lines, 1), { desc = "Sposta in giù" })
vim.keymap.set({ "n", "v" }, "<A-k>", bind(move_lines, -1), { desc = "Sposta in su" })
vim.keymap.set("n", "<Esc>", bind(vim.cmd.nohlsearch), { desc = "Clear search highlights" })

-- CENTERED SCROLLING & SEARCH MOTIONS
vim.keymap.set("n", "<C-d>", bind("<C-d>zz"), { desc = "Scroll down half-page and center" })
vim.keymap.set("n", "<C-u>", bind("<C-u>zz"), { desc = "Scroll up half-page and center" })
vim.keymap.set("n", "n", bind("nzzzv"), { desc = "Next search result centered" })
vim.keymap.set("n", "N", bind("Nzzzv"), { desc = "Previous search result centered" })

-- NORMAL MODE: Indenta la riga corrente con una sola pressione (supporta anche i conteggi, es. 3>)
vim.keymap.set("n", "<", bind("<<"), { desc = "Indent line left" })
vim.keymap.set("n", ">", bind(">>"), { desc = "Indent line right" })

-- VISUAL MODE: Indenta la selezione e la mantiene attiva
vim.keymap.set("v", "<", bind("<gv"), { desc = "Indent left and keep selection" })
vim.keymap.set("v", ">", bind(">gv"), { desc = "Indent right and keep selection" })

-- PASTE WITHOUT OVERWRITING CLIPBOARD
vim.keymap.set("x", "<leader>p", bind([["_dP]]), { desc = "Paste without losing clipboard contents" })



-- DIAGNOSTICS
vim.keymap.set("n", "<leader>d", bind(vim.diagnostic.open_float, { border = "rounded" }), { desc = "Show line diagnostics" })
vim.keymap.set("n", "<leader>n", bind(vim.diagnostic.jump, { count = 1 }), { desc = "Next error" })
vim.keymap.set("n", "<leader>p", bind(vim.diagnostic.jump, { count = -1 }), { desc = "Previous error" })

-- AUTOCOMPLETION NAVIGATION (Valido sia in Insert mode che in Command-line mode)
vim.keymap.set({ "i", "c" }, "<Tab>", pum_key("next"), { expr = true, desc = "Completion: Next item" })
vim.keymap.set({ "i", "c" }, "<S-Tab>", pum_key("prev"), { expr = true, desc = "Completion: Previous item" })
vim.keymap.set({ "i", "c" }, "<CR>", pum_key("confirm"), { expr = true, desc = "Completion: Confirm item" })
vim.keymap.set({ "i", "c" }, "<Esc>", pum_key("close"), { expr = true, desc = "Completion: Close menu" })
