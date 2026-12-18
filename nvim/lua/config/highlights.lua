local M = {}

function M.setup()
    vim.api.nvim_set_hl(0, "ColorColumn", {
        bg = "#444444",
        ctermbg = 238,
    })
end

vim.api.nvim_create_autocmd("ColorScheme", {
    callback = M.setup,
})

M.setup()

return M
