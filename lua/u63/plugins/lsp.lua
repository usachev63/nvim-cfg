local function lsp_setup_autofmt(bufnr, client_id)
  local autofmt_augroup_name = 'u63/lsp_format/' .. bufnr
  local autofmt_augroup = vim.api.nvim_create_augroup(autofmt_augroup_name, {})
  local create_autocmd = function()
    return vim.api.nvim_create_autocmd('BufWritePre', {
      buffer = bufnr,
      group = autofmt_augroup,
      callback = function()
        vim.lsp.buf.format {
          bufnr = bufnr,
          async = false,
          id = client_id,
        }
      end,
    })
  end
  vim.b.u63_lsp_autofmt_id = create_autocmd()
  vim.keymap.set('n', 'yof', function()
    if vim.b.u63_lsp_autofmt_id then
      vim.api.nvim_del_autocmd(vim.b.u63_lsp_autofmt_id)
      vim.b.u63_lsp_autofmt_id = nil
      vim.print("[u63] autofmt disabled")
    else
      vim.b.u63_lsp_autofmt_id = create_autocmd()
      vim.print("[u63] autofmt enabled")
    end
  end, { buffer = bufnr })
end

local function lsp_setup_buf_formatting(bufnr, client_id)
  vim.keymap.set('n', '<Leader>fm',
    function()
      vim.lsp.buf.format({ bufnr = bufnr, id = client_id })
    end,
    { buffer = bufnr }
  )

  lsp_setup_autofmt(bufnr, client_id)
end

vim.diagnostic.config({
  virtual_text = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '●',
      [vim.diagnostic.severity.WARN] = '●',
      [vim.diagnostic.severity.INFO] = '●',
      [vim.diagnostic.severity.HINT] = '●',
    },
  },
})

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('u63/lsp_attach', {}),
  callback = function(args)
    local bufnr = args.buf
    local client_id = args.data.client_id
    local client = vim.lsp.get_client_by_id(client_id)

    vim.b.u63_lsp_enabled = true
    vim.print(string.format("[u63] lsp attached to bufnr %s", bufnr))

    if not client:supports_method('textDocument/willSaveWaitUntil')
        and client:supports_method('textDocument/formatting') then
      lsp_setup_buf_formatting(bufnr, client_id)
    end
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = bufnr })
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, { buffer = bufnr })
  end,
})

vim.lsp.config('*', {
  capabilities = require("cmp_nvim_lsp").default_capabilities()
})

local function lsp_toggle()
  if not vim.b.u63_lsp_enabled then
    vim.b.u63_lsp_enabled = true
    vim.cmd 'lsp enable'
    vim.print("[u63] lsp enabled for this buf")
  else
    vim.b.u63_lsp_enabled = false
    vim.cmd 'lsp disable'
    vim.print("[u63] lsp disabled for this buf")
  end
end

vim.keymap.set('n', 'yol', lsp_toggle)

return {
  { "neovim/nvim-lspconfig" },
  { "mason-org/mason.nvim", opts = {} },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {},
    dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
  },
}
