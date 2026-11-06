return {
	"nvim-telescope/telescope.nvim",
	branch = "0.1.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		"nvim-tree/nvim-web-devicons",
		"folke/todo-comments.nvim",
	},
	config = function()
		local telescope = require("telescope")
		local actions = require("telescope.actions")
		local transform_mod = require("telescope.actions.mt").transform_mod

		-- local trouble = require("trouble")
		-- local trouble_telescope = require("trouble.sources.telescope")

		-- or create your custom action
		-- local custom_actions = transform_mod({
		--   open_trouble_qflist = function(prompt_bufnr)
		--     trouble.toggle("quickfix")
		--   end,
		-- })

		telescope.setup({
			pickers = {
				find_files = {
					-- fd respects .gitignore by default
					find_command = {
						"fd",
						"--type", "f",
						"--strip-cwd-prefix",
						"--hidden",
						"--exclude", ".git",
						"--exclude", "node_modules",
						"--exclude", ".next",
						"--exclude", "dist",
						"--exclude", "build",
					},
				},
				live_grep = {
					additional_args = function()
						return { "--hidden", "--glob=!.git/*", "--glob=!node_modules/*" }
					end,
				},
			},
			defaults = {
				border = true,
				borderchars = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
				file_ignore_patterns = {
				"node_modules/",
				".git/",
				"%.lock",              -- package-lock.json, yarn.lock, pnpm-lock.yaml, Cargo.lock
				"package%-lock%.json",
				"pnpm%-lock%.yaml",
				"yarn%.lock",
				"%.min%.js",
				"%.min%.css",
				"dist/",
				"build/",
				"%.next/",
				"%.turbo/",
				"%.cache/",
				"target/",             -- Rust
				"vendor/",             -- Go / PHP
				"__pycache__/",
				"%.venv/",
				"coverage/",
				"%.DS_Store",
			},
				path_display = { "smart" },
				mappings = {
					i = {
						["<C-k>"] = actions.move_selection_previous, -- move to prev result
						["<C-j>"] = actions.move_selection_next, -- move to next result
						["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
						["<CR>"] = actions.select_default, -- Enter дарахад одоогийн window дээр нээх
						["<C-v>"] = actions.select_vertical, -- босоо split-ээр нээх
						["<C-x>"] = actions.select_horizontal, -- хэвтээ split-ээр нээх
						["<C-t>"] = actions.select_tab, -- шинэ tab-д нээх (current-ыг override хийхгүй)
					},
					n = {
						["<CR>"] = actions.select_default,
						["<C-v>"] = actions.select_vertical,
						["<C-x>"] = actions.select_horizontal,
						["<C-t>"] = actions.select_tab,
					},
				},
			},
		})

		telescope.load_extension("fzf")

		-- set keymaps
		local keymap = vim.keymap -- for conciseness

		keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Fuzzy find files in cwd" })
		keymap.set("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Fuzzy find recent files" })
		keymap.set("n", "<leader>fs", "<cmd>Telescope live_grep<cr>", { desc = "Find string in cwd" })
		keymap.set("n", "<leader>fc", "<cmd>Telescope grep_string<cr>", { desc = "Find string under cursor in cwd" })
		keymap.set("n", "<leader>ft", "<cmd>TodoTelescope<cr>", { desc = "Find todos" })
	end,
}
