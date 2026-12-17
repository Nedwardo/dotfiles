vim.o.number = true
vim.o.relativenumber = true

vim.schedule(function()
	vim.o.clipboard = "unnamedplus"
end)

vim.opt.updatetime = 300

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.g.inverse_scrolloff_size = 5

local function set_dynamic_scrolloff()
	vim.opt.scrolloff = math.ceil(vim.o.lines / 2) - (vim.g.inverse_scrolloff_size + 1)
	-- On odd line count: scroll_off_size*2 - 1 lines
	-- On even: scroll_off_size*2 line
end

vim.api.nvim_create_autocmd("VimResized", {
	pattern = "*",
	callback = set_dynamic_scrolloff,
})

set_dynamic_scrolloff()

vim.diagnostic.config({
	update_in_insert = false,
	severity_sort = true,
	float = { border = "rounded", source = "if_many" },
	underline = { severity = { min = vim.diagnostic.severity.WARN } },

	virtual_text = true,

	-- Auto open the float, so you can easily read the errors when jumping with `[d` and `]d`
	jump = {
		on_jump = function(_, bufnr)
			vim.diagnostic.open_float(bufnr, { scope = "cursor", focus = false })
		end,
	},
})
vim.o.undofile = true

vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

require("lazy-bootstrap")
require("lazy").setup("plugins")
require("keybinds")

vim.cmd.colorscheme("tokyonight")
vim.o.termguicolors = true
