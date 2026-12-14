# neovim-cfg

Personal Neovim configuration based on AstroNvim. Plugin settings live in
`lua/plugins/`, and `lazy-lock.json` pins plugin versions.

## Install

Clone the repository 

```sh
git clone https://github.com/ryan-mangeno/neovim-cfg.git neovim-cfg
```

If you already have a Neovim config, move it to an unused backup path first.
On a machine with the default XDG paths, link the clone as your config.

```sh
mkdir -p ~/.config
ln -s neovim-cfg ~/.config/nvim
nvim
```

The first launch installs plugins. Use `:Lazy restore` to restore the pinned
versions. Language tools such as `rust-analyzer` and `clangd` are installed
separately and should be on your `PATH`. 

## Themes and fonts

Use `<Leader>ft` to preview and save a colorscheme. Use `<Leader>fF` on
Linux to select a Ghostty font. Install the corresponding Nerd Font before
selecting it. Hurmit Nerd Font Mono is available alongside the existing choices.

## Graph paper in Ghostty

![Neovim with a graph-paper background in Ghostty](screenshots/neovim-graph.png)

Open Neovim directly in Ghostty to see the graph-paper background. The Lua
configuration loads the bundled PNG from `ghostty/nvim-grid.png`. The optional
Ghostty shader is available separately at `ghostty/nvim-grid.glsl`.
