---@class Options
local M = {}

---@class Options
---
---Options for u63-nvim-cfg.
---
---@field cpp Options_Cpp
---@field tex Options_Tex
---@field langmapper Options_Langmapper
---@field dap Options_Dap
---@field markdown Options_Markdown
---@field treesitter Options_Treesitter
---@field ultisnips Options_Ultisnips
---@field rust Options_Rust

---@class Options_Cpp
---
---@field enabled boolean

---@class Options_Tex
---
---@field enabled boolean
---@field autowrite boolean

---@class Options_Langmapper
---
---@field enabled boolean

---@class Options_Dap
---
---@field enabled boolean

---@class Options_Markdown
---
---@field enabled boolean

---@class Options_Treesitter
---
---@field enabled boolean

---@class Options_Ultisnips
---
---@field enabled boolean

---@class Options_Rust
---
---@field enabled boolean

---Default u63-nvim-cfg options.
---
---@type Options
local default_options = {
  cpp = {
    enabled = false,
  },
  tex = {
    enabled = false,
    autowrite = false,
  },
  langmapper = {
    enabled = false,
  },
  dap = {
    enabled = false,
  },
  markdown = {
    enabled = false,
  },
  treesitter = {
    enabled = false,
  },
  ultisnips = {
    enabled = false,
  },
  rust = {
    enabled = false,
  },
}

---Handle u63-nvim-cfg options provided by the user.
---
---@param opts any Raw, user-provided options for u63-nvim-cfg.
---@return Options M Processed and ready-to-use options table.
---Throws an error if provided options are ill-formed.
function M.init(opts)
  opts = opts or {}
  if type(opts) ~= 'table' then
    error('[u63.options] init called with non-table second argument!', 3)
  end
  opts = vim.tbl_deep_extend('force', default_options, opts)
  setmetatable(M, { __index = opts })
  return M
end

return M
