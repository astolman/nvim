let mapleader = ' '

" tab size for different filetypes
augroup FileTypeSpecificAutocommands
	autocmd FileType cpp setlocal shiftwidth=2 expandtab
	autocmd FileType python setlocal shiftwidth=4 expandtab
augroup END

"saving and quitting
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>wq :wq<CR>
vnoremap <MiddleMouse> y

"reverse ; and :
nnoremap ; :
nnoremap : ;
vnoremap ; :
vnoremap : ;

"sneak
let g:sneak#s_next = 1
"navigating buffers
nnoremap <silent> <left> :bp<CR>
nnoremap <silent> <right> :bn<CR>

"quickscope
let g:qs_highlight_on_keys = ['f', 'F', 't', 'T']
let g:qs_max_chars=500

"vscode bindings
"gd -> goToDefinition seems to be defined by default
nnoremap gr <Cmd>lua require('vscode-neovim').call('editor.action.goToReferences')<CR>
nnoremap gy <Cmd>lua require('vscode-neovim').call('editor.action.goToTypeDefinition')<CR>
nnoremap gi <Cmd>lua require('vscode-neovim').call('editor.action.goToImplementation')<CR>
nnoremap <leader>cn <Cmd>lua require('vscode-neovim').call('editor.action.rename')<CR>

" Error navigation
nnoremap <leader>e <Cmd>lua require('vscode-neovim').call('editor.action.marker.next')<CR>
nnoremap <leader>E <Cmd>lua require('vscode-neovim').call('editor.action.marker.prev')<CR>
nnoremap <leader>p <Cmd>lua require('vscode-neovim').call('workbench.actions.view.problems')<CR>
nnoremap <leader>f <Cmd>lua require('vscode-neovim').call('editor.action.quickFix')<CR>

" Searching
set ignorecase
set smartcase
nnoremap * /\C\<<C-R><C-W>\><CR>
nnoremap # ?\C\<<C-R><C-W>\><CR>
