# README

See [AGENTS.md](AGENTS.md) for project guidelines.

## Install requirements

Mason installs the language servers and formatters, and nvim-treesitter installs the parsers, the first time Neovim starts. They need these tools on `PATH`, all listed in the repository's `Brewfile`:

- `go`, `python` and `node` (with `npm`), so Mason can build or download its packages.
- `tree-sitter-cli` and a C compiler (Xcode Command Line Tools on macOS) to build Treesitter parsers.
- `ripgrep` for the Snacks file and text pickers.
- `imagemagick` and `mermaid-cli` to preview images and Mermaid diagrams in Markdown.
