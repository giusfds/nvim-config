# Cola: nvim como VS Code

## Instalar em outra máquina

```sh
git clone https://github.com/giusfds/nvim-config.git ~/.config/nvim
nvim   # na primeira vez instala os plugins sozinho
```

Precisa de Neovim 0.11+, git, uma Nerd Font no terminal e o `tree-sitter` (para as cores de sintaxe): `brew install tree-sitter-cli`. Atualizar: `git pull` em `~/.config/nvim`.

## Atalhos

Modos: `i` para digitar, `Esc` para voltar. `:q` sai, `:wq` salva e sai.
Espaço e espere = menu com todos os atalhos (which-key).

| VS Code | nvim |
|---|---|
| Cmd+S | Ctrl+S |
| Cmd+B (explorer) | Ctrl+B (`a` cria, `d` apaga, `r` renomeia) |
| ir para os arquivos / voltar | Option+← / Option+→ |
| Cmd+P | Ctrl+P |
| Cmd+Shift+F | Espaço f |
| Cmd+Shift+P | Espaço p |
| Ctrl+` terminal | Ctrl+J |
| Cmd+W | Option+W (Cmd+W fecha a guia do herdr) |
| trocar aba | Tab / Shift+Tab |
| Cmd+/ | Ctrl+/ |
| F12 / F2 | F12 definição / F2 renomear |
| Cmd+. | Espaço . |
| Alt+↑/↓ mover linha | Alt+↑/↓ |

Mouse funciona (clicar, selecionar, rolar). `:Mason` instala linguagens. `:Lazy` gerencia plugins.
