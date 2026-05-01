return {
	{
		"mfussenegger/nvim-dap",
		keys = function()
			local dap = require("dap")
			return {
				{ "<leader>db", dap.toggle_breakpoint, desc = "Toggle Breakpoint" },
				{ "<leader>dc", dap.continue, desc = "Continue" },
				{ "<leader>dC", dap.run_to_cursor, desc = "Run to Cursor" },
				{ "<leader>dT", dap.terminate, desc = "Terminate" },
			}
		end,
	},
	{
		"rcarriga/nvim-dap-ui",
		config = function()
			local dapui = require("dapui")
			local dap = require("dap")
			dapui.setup()

			dap.listeners.before.attach.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.launch.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated.dapui_config = function()
				dapui.close()
			end
			dap.listeners.before.event_exited.dapui_config = function()
				dapui.close()
			end
		end,
		keys = {
			{
				"<leader>du",
				function()
					require("dapui").toggle({})
				end,
				desc = "Toggle DAP UI",
			},
		},
		dependencies = {
			{
				"jay-babu/mason-nvim-dap.nvim",
				opts = {
					handlers = {},
					automatic_installation = false,
					ensure_installed = {}, -- Managed externally or add "debugpy" here
				},
				dependencies = {
					"mfussenegger/nvim-dap",
					"mason-org/mason.nvim",
				},
			},
			{
				"mfussenegger/nvim-dap-python",
				-- lazy = true,
				config = function()
					local python_path = vim.fn.exepath("python3") or "/Applications/anaconda3/envs/moller/bin/python"
					require("dap-python").setup(python_path)
				end,
				dependencies = {
					"mfussenegger/nvim-dap",
				},
			},
			{
				"nvim-neotest/nvim-nio",
			},
			{
				"theHamsta/nvim-dap-virtual-text",
				config = true,
				dependencies = {
					"mfussenegger/nvim-dap",
				},
			},
		},
	},
}
