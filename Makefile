PACKAGES := kitty nvim

STOW := stow --no-folding --dir="$(CURDIR)" --target="$(HOME)"

.PHONY: install uninstall restow dry-run brew-install brew-update brew-upgrade

install:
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
