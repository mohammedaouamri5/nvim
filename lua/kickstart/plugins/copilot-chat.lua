-- lua/kickstart/plugins/copilot-chat.lua

-- GitHub Copilot Chat for Neovim.
-- Works on top of the authentication already handled by copilot.vim.
vim.pack.add { 'https://github.com/CopilotC-Nvim/CopilotChat.nvim' }

require('CopilotChat').setup {
	window = {
		layout = 'float',
		width = 0.8,
		height = 0.8,
		border = 'rounded',
		title = ' 🤖 Copilot Chat ',
	},
	auto_insert_mode = true,
	show_help = true,
}

-- Ask a one-off question from a prompt without opening the chat window first.
local function quick_chat()
	vim.ui.input({ prompt = 'Copilot: ' }, function(input)
		if input and input ~= '' then
			require('CopilotChat').ask(input)
		end
	end)
end

-- Explain / review / test / fix the current visual selection.
-- The default `resources = 'selection'` automatically prepends `#selection`,
-- which reads the visual marks, so we only need to send the prompt.
local function ask_selection(prompt)
	return function()
		require('CopilotChat').ask(prompt, { selection = 'visual' })
	end
end

-- Normal mode: chat control
vim.keymap.set('n', '<leader>ac', '<cmd>CopilotChatToggle<cr>', { desc = 'Copilot Chat: Toggle window' })
vim.keymap.set('n', '<leader>aq', quick_chat, { desc = 'Copilot Chat: Quick question' })
vim.keymap.set('n', '<leader>ap', '<cmd>CopilotChatPrompts<cr>', { desc = 'Copilot Chat: Prompt picker' })
vim.keymap.set('n', '<leader>am', '<cmd>CopilotChatModels<cr>', { desc = 'Copilot Chat: Model picker' })
vim.keymap.set('n', '<leader>ar', '<cmd>CopilotChatReset<cr>', { desc = 'Copilot Chat: Reset' })
vim.keymap.set('n', '<leader>ax', '<cmd>CopilotChatStop<cr>', { desc = 'Copilot Chat: Stop generation' })

-- Visual mode: act on the selected code
vim.keymap.set('v', '<leader>ae', ask_selection('Explain the selected code.'), { desc = 'Copilot Chat: Explain selection' })
vim.keymap.set('v', '<leader>ar', ask_selection('Review the selected code for bugs and improvements.'), { desc = 'Copilot Chat: Review selection' })
vim.keymap.set('v', '<leader>at', ask_selection('Generate tests for the selected code.'), { desc = 'Copilot Chat: Tests for selection' })
vim.keymap.set('v', '<leader>af', ask_selection('Fix the problems in the selected code.'), { desc = 'Copilot Chat: Fix selection' })
