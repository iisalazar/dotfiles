-- Bicep and C#. TypeScript, JSON and Markdown come from the LazyVim extras
-- imported in lua/config/lazy.lua. Both servers below need the .NET SDK.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "bicep", "c_sharp" } },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bicep = { cmd = { "bicep-lsp" } },
        roslyn_ls = {},
        ["*"] = {
          -- gd, gr, gD and gI are LazyVim defaults
          -- stylua: ignore
          keys = {
            { "gi", function() Snacks.picker.lsp_implementations() end, desc = "Goto Implementation" },
            { "gt", function() Snacks.picker.lsp_type_definitions() end, desc = "Goto Type Definition" },
            { "gh", function() vim.lsp.buf.hover() end, desc = "Hover" },
          },
        },
      },
    },
  },
}
