# pxl.vim

Vim/Neovim syntax highlighting plugin for the [PXL](https://github.com/kylestewart/pxl) pixel shader language.

## Features

- Syntax highlighting for all PXL language constructs
- Filetype detection for `.pxl` files
- Proper `commentstring` for comment toggling
- Vim help documentation (`:help pxl`)

<!-- Screenshot placeholder -->
<!-- ![pxl.vim syntax highlighting](screenshot.png) -->

## Installation

**lazy.nvim**
```lua
{ 'kylestewart/pxl.vim', ft = 'pxl' }
```

**vim-plug**
```vim
Plug 'kylestewart/pxl.vim'
```

**packer**
```lua
use 'kylestewart/pxl.vim'
```

**Manual**

Clone into your Vim/Neovim pack directory:
```sh
# Vim
git clone https://github.com/kylestewart/pxl.vim ~/.vim/pack/plugins/start/pxl.vim

# Neovim
git clone https://github.com/kylestewart/pxl.vim ~/.local/share/nvim/site/pack/plugins/start/pxl.vim
```

## What Gets Highlighted

| Element            | Example                          | Highlight Group |
|--------------------|----------------------------------|-----------------|
| Comments           | `# this is a comment`            | Comment         |
| Numbers            | `42`, `0xFF`, `077`              | Number          |
| Directives         | `@advanced`, `@gray`, `@palette` | PreProc         |
| Palette colors     | `ff3388` (inside palette block)  | Constant        |
| Macro definitions  | `%cx`, `%h-block-size`           | Define          |
| Variables          | `x`, `y`, `w`, `h`, `f`, `s`, `p` | Identifier    |
| Stack operations   | `dup`, `swap`, `drop`, `over`    | Function        |
| Operators          | `min`, `max`, `abs`, `==`        | Operator        |
| Advanced ops       | `sin`, `cos`, `hypot`, `sqrt`    | Special         |
| Control flow       | `IF`, `ELSE`, `ENDIF`            | Conditional     |

## Example

```
@advanced
%cx { x w 2 / - }
%cy { y h 2 / - }

cx cy hypot 3 >>
dup 128 > IF drop 255 ELSE 2 * ENDIF
```

## License

MIT - Copyright Kyle Stewart
