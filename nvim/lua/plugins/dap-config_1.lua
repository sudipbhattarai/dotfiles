return {
	"mfussenegger/nvim-dap",
	dependencies = {
		"rcarriga/nvim-dap-ui",
		"nvim-neotest/nvim-nio",
	},

	config = function()
		local dap, dapui = require("dap"), require("dapui")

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

		-- DAP keymaps
		vim.keymap.set("n", "<Leader>dt", dap.toggle_breakpoint, { desc = "Debug: toggle breakpoint" })
		vim.keymap.set("n", "<Leader>dc", dap.continue, { desc = "Debug: continue execution" })
		vim.keymap.set("n", "<Leader>dn", dap.step_over, { desc = "Debug: Step over" })
		vim.keymap.set("n", "<Leader>di", dap.step_into, { desc = "Debug: Step into" })
		vim.keymap.set("n", "<Leader>do", dap.step_out, { desc = "Debug: Step out" })
		vim.keymap.set("n", "<Leader>dr", dap.run_to_cursor, { desc = "Debug: Run to cursor" })
		vim.keymap.set("n", "<Leader>dl", dap.run_last, { desc = "Debug: Run last" })

		-- -- LLDB adapter config (macOS/LLVM/ROOT)
		dap.adapters.lldb = {
			type = "executable",
			command = "/usr/bin/lldb-vscode", -- Ensure lldb-vscode is available
			name = "lldb",
		}

		-- C++ DAP config — for ROOT macros compiled as executables
		dap.configurations.cpp = {
			{
				name = "Debug ROOT macro (compiled)",
				type = "lldb",
				request = "launch",
				program = "/Users/sudip/softwares/ROOT/6.32.08/install/bin/root.exe",
				cwd = "${workspaceFolder}",
				stopOnEntry = false,
				args = { "${file}" },
				runInTerminal = true,
			},
		}
	end,
}
