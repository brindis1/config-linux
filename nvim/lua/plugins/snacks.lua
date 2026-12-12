return {
    {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
		opts = {
			-- your configuration comes here
			-- or leave it empty to use the default settings
			-- refer to the configuration section below
			-- bigfile = { enabled = true },
			dashboard = {
				enabled = true,
				preset = {
					header = table.concat({
					  "     ",
					  "     ",
					  "     ",
					  "                                                                     ",        
					  "       ████ ██████           █████      ██                      ",
					  "      ███████████             █████                              ",
					  "     █████████ ███████████████████ ███   ███████████   ",
					  "    █████████  ███    █████████████ █████ ██████████████   ",
					  "   █████████ ██████████ █████████ █████ █████ ████ █████   ",
					  " ███████████ ███    ███ █████████ █████ █████ ████ █████  ",
					  "██████  █████████████████████ ████ █████ █████ ████ ██████ ",
					  "     ",
					  "     ",
					  "     ",
					  }, "\n"),
					keys = {
						{ icon = "󰇥 ", key = "o", desc = "Open Folder (Yazi)", action = ":Yazi cwd" },
						{ icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
						{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
						{ icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
						{ icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
						{ icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
						{ icon = " ", key = "s", desc = "Restore Session", section = "session" },
						{ icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
						{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
					},
				},
			},
			explorer = { enabled = false },
			indent = { enabled = true },
			input = { enabled = true },
			--picker = { enabled = true },
			notifier = { enabled = true },
			quickfile = { enabled = true },
			scope = { enabled = true },
			scroll = { enabled = true },
			--  statuscolumn = { enabled = true },
			words = { enabled = true },
			rename = { enabled = true }, 
		},
    }

}
