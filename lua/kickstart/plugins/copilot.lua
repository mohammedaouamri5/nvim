-- lua/kickstart/plugins/copilot.lua

-- 1. Add the plugin to the pack manager
vim.pack.add { 'https://github.com/github/copilot.vim' }

-- Disable Copilot's default <Tab> mapping so it doesn't clash with anything
vim.g.copilot_no_tab_map = true

-- Use the language server bundled with the plugin instead of `npx`.
-- The default `npx` path spends ~5 seconds resolving/downloading the latest
-- server on every Neovim start, which delays the first suggestion badly.
vim.g.copilot_npx_command = 0

-- 2. Inline completion keymaps
-- copilot.vim exposes Vim functions (fn['copilot#...']), so we map them here.

-- Accept the whole suggestion
vim.keymap.set('i', '<C-g>', function()
	return vim.fn['copilot#Accept']('')
end, { expr = true, silent = true, replace_keycodes = false, desc = 'Copilot Accept' })

-- Accept the next line of the suggestion
vim.keymap.set('i', '<M-l>', function()
	return vim.fn['copilot#AcceptLine']('')
end, { expr = true, silent = true, replace_keycodes = false, desc = 'Copilot Accept Line' })

-- Accept the next word of the suggestion
vim.keymap.set('i', '<M-w>', function()
	return vim.fn['copilot#AcceptWord']('')
end, { expr = true, silent = true, replace_keycodes = false, desc = 'Copilot Accept Word' })

-- Cycle forward
vim.keymap.set('i', '<c-;>', function()
	return vim.fn['copilot#Next']()
end, { expr = true, silent = true, desc = 'Copilot Next' })

-- Cycle backward
vim.keymap.set('i', '<c-,>', function()
	return vim.fn['copilot#Previous']()
end, { expr = true, silent = true, desc = 'Copilot Prev' })

-- Dismiss / clear the current suggestion
vim.keymap.set('i', '<c-x>', function()
	return vim.fn['copilot#Dismiss']()
end, { expr = true, silent = true, desc = 'Copilot Dismiss' })

-- 3. Commands & toggles
-- Enable/disable Copilot scoped to the current buffer when used with a bang.
local function copilot_toggle()
	if vim.fn['copilot#Enabled']() == 1 then
		vim.cmd 'Copilot disable'
		vim.notify('Copilot disabled', vim.log.levels.INFO)
	else
		vim.cmd 'Copilot enable'
		vim.notify('Copilot enabled', vim.log.levels.INFO)
	end
end

vim.keymap.set('n', '<leader>ae', copilot_toggle, { desc = 'Copilot: Toggle enable/disable' })
vim.keymap.set('n', '<leader>as', '<cmd>Copilot status<cr>', { desc = 'Copilot: Status' })
vim.keymap.set('n', '<leader>ao', '<cmd>Copilot setup<cr>', { desc = 'Copilot: Setup / authenticate' })
