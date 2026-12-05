local augroup = vim.api.nvim_create_augroup('u63/formatter_bind', {})
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'astro', 'css', 'markdown' },
  callback = function()
    vim.keymap.set('n', '<Leader>fm', ':Format<CR>', { buffer = true })
  end,
  group = augroup,
})

return {
  {
    "mhartington/formatter.nvim",
    lazy = false,
    config = function()
      require("formatter").setup({
        filetype = {
          astro = require("formatter.defaults.prettier"),
          css = require("formatter.filetypes.css").prettier,
          markdown = function() return { exe = "dprint", args = { "fmt", "--stdin", ".md" }, stdin = true } end,
        }
      })
    end,
  }
}
