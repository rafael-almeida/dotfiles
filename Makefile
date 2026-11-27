PACKAGES := kitty nvim rumdl

STOW := stow --no-folding --dir="$(CURDIR)" --target="$(HOME)"

.PHONY: install uninstall restow dry-run \
        stow-install \
        brew-install brew-update brew-upgrade \
        pre-commit-install pre-commit-update

install: stow-install pre-commit-install

stow-install:
	$(STOW) $(PACKAGES)

uninstall:
	$(STOW) -D $(PACKAGES)

restow:
	$(STOW) -R $(PACKAGES)

dry-run:
	$(STOW) -n -v $(PACKAGES)

brew-install:
	brew bundle --file=Brewfile --no-upgrade

brew-update:
	brew update

brew-upgrade: brew-update
	brew upgrade

pre-commit-install:
	pre-commit install --install-hooks

pre-commit-update:
	pre-commit autoupdate
