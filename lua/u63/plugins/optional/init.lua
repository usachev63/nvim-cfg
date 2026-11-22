local u_options = require("u63.options")

return {
  { import = 'u63/plugins/optional/cpp',        enabled = u_options.cpp.enabled },
  { import = 'u63/plugins/optional/tex',        enabled = u_options.tex.enabled },
  { import = 'u63/plugins/optional/langmapper', enabled = u_options.langmapper.enabled },
  { import = 'u63/plugins/optional/dap',        enabled = u_options.dap.enabled },
  { import = 'u63/plugins/optional/markdown',   enabled = u_options.markdown.enabled },
  { import = 'u63/plugins/optional/treesitter', enabled = u_options.treesitter.enabled },
  { import = 'u63/plugins/optional/ultisnips',  enabled = u_options.ultisnips.enabled },
  { import = 'u63/plugins/optional/rust',       enabled = u_options.rust.enabled },
}
