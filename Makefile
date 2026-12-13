# make            compile the examples
# make install    link the package as @local/mules, so that any deck can import it
# make uninstall  remove that link
# make logo       the logo and the square icon, as SVG, PDF and PNG
# make thumbnail  the template's first slide, for Typst Universe
# make bundle     the files submitted to Typst Universe, in dist/

VERSION := $(shell sed -n 's/^version = "\(.*\)"/\1/p' typst.toml)
DATA    := $(or $(XDG_DATA_HOME),$(HOME)/.local/share)
LOCAL   := $(DATA)/typst/packages/local/mules

.PHONY: examples install uninstall logo thumbnail bundle check

# The template imports @preview/mules; these compile it against this checkout.
LINK := mkdir -p .check/preview/mules && ln -sfn $(CURDIR) .check/preview/mules/$(VERSION)

examples:
	$(LINK)
	typst compile --package-path .check examples/demo.typ
	typst compile --package-path .check --input script=true examples/demo.typ examples/demo-script.pdf
	rm -rf .check

install:
	mkdir -p $(LOCAL)
	ln -sfn $(CURDIR) $(LOCAL)/$(VERSION)
	@echo 'installed: #import "@local/mules:$(VERSION)": *'

uninstall:
	rm -f $(LOCAL)/$(VERSION)

logo:
	typst compile --root . logo/logo.typ logo/logo.svg
	typst compile --root . logo/logo.typ logo/logo.pdf
	typst compile --root . --ppi 300 logo/logo.typ logo/logo.png
	typst compile --root . --input icon=true logo/logo.typ logo/icon.svg
	typst compile --root . --input icon=true logo/logo.typ logo/icon.pdf
	typst compile --root . --input icon=true --ppi 260 logo/logo.typ logo/icon.png

thumbnail:
	$(LINK)
	typst compile --package-path .check --pages 1 --ppi 250 template/main.typ thumbnail.png
	rm -rf .check

# What goes to github.com/typst/packages, under packages/preview/mules/$(VERSION).
bundle:
	rm -rf dist && mkdir -p dist
	cp -r typst.toml lib.typ src template README.md LICENSE thumbnail.png docs dist/
	mkdir -p dist/logo && cp logo/logo.svg dist/logo/
	mkdir -p dist/examples && cp examples/demo.typ examples/demo.pdf examples/demo-script.pdf dist/examples/
	rm -f dist/template/*.pdf

# The template compiles against this checkout, as slides and as a script.
check: examples
	$(LINK)
	typst compile --package-path .check template/main.typ .check/main.pdf
	typst compile --package-path .check --input script=true template/main.typ .check/script.pdf
	rm -rf .check
