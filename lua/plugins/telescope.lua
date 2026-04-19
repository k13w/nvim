return {
  'nvim-telescope/telescope.nvim', version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    'nvim-telescope/telescope-ui-select.nvim',
    'nvim-tree/nvim-web-devicons',
  },
  config = function()
    local themes = require('telescope.themes')
    require('telescope').setup({
      defaults = {
        layout_strategy = 'horizontal',
        layout_config = {
          horizontal = {
            prompt_position = 'top',
            preview_width = 0.55,
            width = 0.87,
            height = 0.80,
            preview_cutoff = 0,
          },
        },
        sorting_strategy = 'ascending',
        borderchars = {
          '─', '│', '─', '│', '╭', '╮', '╯', '╰',
        },
        prompt_prefix = ' ',
        selection_caret = ' ',
      },
      extensions = {
        ['ui-select'] = { themes.get_dropdown({}) },
      },
    })

    pcall(require('telescope').load_extension, 'fzf')
    pcall(require('telescope').load_extension, 'ui-select')
  end,
}
