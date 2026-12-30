local function setup_keymaps()
  vim.keymap.set({ 'n', 'x', 'o' }, 's', '<Plug>(leap)')
  vim.keymap.set({ 'x', 'o' }, 'x', '<Plug>(leap-next-to)')
  vim.keymap.set('n', 'S', '<Plug>(leap-from-window)')
  vim.keymap.set({ 'n', 'x', 'o' }, 'gs', '<Plug>(leap-visit)')
  vim.keymap.set({ 'x', 'o' }, 'ar', '<Plug>(leap-visit-text-object)')
  vim.keymap.set({ 'x', 'o' }, 'ir', '<Plug>(leap-visit-inner-text-object)')
  vim.keymap.set('o', 'rr', function()
    return (vim.v.count == 0 and '1' or '') .. '<Plug>(leap-visit)'
  end, { expr = true })
end

return {
  {
    "https://codeberg.org/andyg/leap.nvim",
    lazy = false,
    config = function()
      setup_keymaps()
    end,
  },
}
