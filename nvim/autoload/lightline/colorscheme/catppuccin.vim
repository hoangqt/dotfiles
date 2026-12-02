" Catppuccin colorscheme for lightline.vim (mirrors catppuccin/nvim palette)
let s:c = {}
if has('nvim')
  silent! let s:c = luaeval('require("catppuccin.palettes").get_palette()')
endif

" Fallback to Catppuccin Macchiato palette
let s:base     = get(s:c, 'base',     '#24273a')
let s:mantle   = get(s:c, 'mantle',   '#1e2030')
let s:surface0 = get(s:c, 'surface0', '#363a4f')
let s:surface1 = get(s:c, 'surface1', '#494d64')
let s:overlay0 = get(s:c, 'overlay0', '#6e738d')
let s:subtext0 = get(s:c, 'subtext0', '#a5adcb')
let s:text     = get(s:c, 'text',     '#cad3f5')
let s:blue     = get(s:c, 'blue',     '#8aadf4')
let s:green    = get(s:c, 'green',    '#a6da95')
let s:mauve    = get(s:c, 'mauve',    '#c6a0f6')
let s:red      = get(s:c, 'red',      '#ed8796')
let s:yellow   = get(s:c, 'yellow',   '#eed49f')

let s:p = {'normal': {}, 'inactive': {}, 'insert': {}, 'replace': {}, 'visual': {}, 'tabline': {}}

let s:p.normal.left     = [ [ s:mantle, s:blue, 'bold' ], [ s:blue, s:surface0 ] ]
let s:p.normal.middle   = [ [ s:text, s:mantle ] ]
let s:p.normal.right    = [ [ s:mantle, s:blue, 'bold' ], [ s:blue, s:surface0 ] ]
let s:p.normal.error    = [ [ s:base, s:red ] ]
let s:p.normal.warning  = [ [ s:base, s:yellow ] ]

let s:p.insert.left     = [ [ s:base, s:green, 'bold' ], [ s:green, s:surface0 ] ]
let s:p.replace.left    = [ [ s:base, s:red, 'bold' ], [ s:red, s:surface0 ] ]
let s:p.visual.left     = [ [ s:base, s:mauve, 'bold' ], [ s:mauve, s:surface0 ] ]

let s:p.inactive.left   = [ [ s:blue, s:mantle ], [ s:surface1, s:mantle ] ]
let s:p.inactive.middle = [ [ s:overlay0, s:mantle ] ]
let s:p.inactive.right  = [ [ s:overlay0, s:mantle ], [ s:overlay0, s:mantle ] ]

let s:p.tabline.left    = [ [ s:subtext0, s:surface0 ] ]
let s:p.tabline.middle  = [ [ s:overlay0, s:mantle ] ]
let s:p.tabline.right   = [ [ s:subtext0, s:surface0 ] ]
let s:p.tabline.tabsel  = [ [ s:mantle, s:blue, 'bold' ] ]

let g:lightline#colorscheme#catppuccin#palette = lightline#colorscheme#fill(s:p)
