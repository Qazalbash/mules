# make            compile the examples
# make install    link the package as @local/mules, so that any deck can import it
# make uninstall  remove that link
# make thumbnail  the pictures the README and the template show
# make logo       the logo and the square icon, as SVG, PDF and PNG

VERSION := $(shell sed -n 's/^version = "\(.*\)"/\1/p' typst.toml)
DATA    := $(or $(XDG_DATA_HOME),$(HOME)/.local/share)
LOCAL   := $(DATA)/typst/packages/local/mules

.PHONY: examples install uninstall thumbnail logo check

examples:
	typst compile --root . examples/demo.typ
	typst compile --root . --input script=true examples/demo.typ examples/demo-script.pdf

install:
	mkdir -p $(LOCAL)
	ln -sfn $(CURDIR) $(LOCAL)/$(VERSION)
	@echo 'installed: #import "@local/mules:$(VERSION)": *'

uninstall:
	rm -f $(LOCAL)/$(VERSION)

thumbnail:
	typst compile --root . --pages 1 --ppi 120 examples/demo.typ thumbnail.png

logo:
	typst compile --root . logo/logo.typ logo/logo.svg
	typst compile --root . logo/logo.typ logo/logo.pdf
	typst compile --root . --ppi 300 logo/logo.typ logo/logo.png
	typst compile --root . --input icon=true logo/logo.typ logo/icon.svg
	typst compile --root . --input icon=true logo/logo.typ logo/icon.pdf
	typst compile --root . --input icon=true --ppi 260 logo/logo.typ logo/icon.png

# The template compiles against this checkout, as slides and as a script.
check: examples
	mkdir -p .check/local/mules && ln -sfn $(CURDIR) .check/local/mules/$(VERSION)
	typst compile --package-path .check template/main.typ .check/main.pdf
	typst compile --package-path .check --input script=true template/main.typ .check/script.pdf
	rm -rf .check
