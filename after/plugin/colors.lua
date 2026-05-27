
function ColorMyPencils(color)
	color = color or "rose-pine"
	vim.cmd.colorscheme(color)

	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
end

ColorMyPencils()

-- Set up an autocommand to reapply the function when entering a window
vim.api.nvim_create_autocmd("WinEnter", {
    callback = function()
        ColorMyPencils()
    end
})
