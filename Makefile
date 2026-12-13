# make            compile the examples
# make install    link the package as @local/mules, so that any deck can import it
# make uninstall  remove that link
# make thumbnail  the pictures the README and the template show

VERSION := $(shell sed -n 's/^version = "\(.*\)"/\1/p' typst.toml)
DATA    := $(or $(XDG_DATA_HOME),$(HOME)/.local/share)
LOCAL   := $(DATA)/typst/packages/local/mules

.PHONY: examples install uninstall thumbnail check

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

# The template compiles against this checkout, as slides and as a script.
check: examples
	mkdir -p .check/local/mules && ln -sfn $(CURDIR) .check/local/mules/$(VERSION)
	typst compile --package-path .check template/main.typ .check/main.pdf
	typst compile --package-path .check --input script=true template/main.typ .check/script.pdf
	rm -rf .check
