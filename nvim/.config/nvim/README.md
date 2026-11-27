# README

See [AGENTS.md](AGENTS.md) for project guidelines.

## Install requirements

The repository's `make brew-install` target installs the tools in the Brewfile. Use Neovim 0.12 or newer, Git 2.19 or newer for plugin installation, and `ripgrep` for the Snacks search pickers.

Automatic tool installation targets macOS. On Linux ARM64, Mason reports `clangd` as unsupported and retries the install on each editor launch.

- Put `go`, `python3` (with pip and venv), and `node` (with npm) on `PATH` for Mason. Mason and Treesitter also use standard command-line tools such as `curl`, `tar`, `gzip`, and `unzip`.
- Install Tree-sitter CLI 0.26.1 or newer with your system package manager (`brew install tree-sitter-cli` on macOS). Treesitter and CodeDiff's local build both need a C compiler (`xcode-select --install` on macOS).

### Feature-specific tools

- UndoTree uses the system's `diff` command. Review export and the clipboard mappings use a [Neovim clipboard provider](https://neovim.io/doc/user/provider.html#clipboard), such as the built-in macOS `pbcopy` and `pbpaste` commands, `wl-clipboard` on Wayland, or `xclip` on X11.
- Snacks image previews need a terminal that supports the Kitty graphics protocol, such as Kitty. ImageMagick converts other image formats to PNG. Mermaid previews also use `mermaid-cli` and a Chrome executable Puppeteer can locate. For remote images, Snacks uses `curl` or `wget`.
- For PDF previews, install Ghostscript. For LaTeX math, install the `latex` parser with `:TSInstall latex`. Snacks previews use `tectonic` or `pdflatex`, while inline Markdown math rendering uses `utftex` or `latex2text` (from `pylatexenc`).
- Kitty's built-in Nerd Font fallback supplies icons alongside regular JetBrains Mono. In terminals without those glyphs, Markdown styling still works, and some icons may appear as empty spaces or replacement boxes.
