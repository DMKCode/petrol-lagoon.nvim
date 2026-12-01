" Vim/Neovim colorscheme loader for Petrol Lagoon
" Palette source: https://github.com/mbadolato/iTerm2-Color-Schemes/blob/master/vim/Petrol-Lagoon.vim
" Plugin structure inspired by: https://github.com/folke/tokyonight.nvim
"
" The actual highlight groups live in Lua (see lua/petrol-lagoon/), this
" file just bootstraps them so `:colorscheme petrol-lagoon` works.

if exists('g:colors_name')
  hi clear
endif

if !has('nvim')
  echohl ErrorMsg
  echom 'petrol-lagoon: this colorscheme requires Neovim (it is implemented in Lua).'
  echohl None
  finish
endif

set background=dark
let g:colors_name = 'petrol-lagoon'

lua require('petrol-lagoon').load()
