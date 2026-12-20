-- C# convention is 4 spaces; the language server formats with these values
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("csharp_indent", { clear = true }),
  pattern = "cs",
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.shiftwidth = 4
  end,
})
