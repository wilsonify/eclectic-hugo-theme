HUGO ?= hugo
SITE_DIR := exampleSite
PUBLIC_DIR := $(SITE_DIR)/public
BASE_URL ?= https://wilsonify.github.io/eclectic-hugo-theme/

# On Windows the tracked exampleSite/themes/eclectic symlink is checked out as a
# plain file. Point Hugo at the repository directory directly there.
ifeq ($(OS),Windows_NT)
  HUGO_THEME_FLAGS := --themesDir "$(abspath ..)" --theme "$(notdir $(CURDIR))"
else
  HUGO_THEME_FLAGS :=
endif

.PHONY: all build check clean serve help

all: build

build: clean
	$(HUGO) --source $(SITE_DIR) $(HUGO_THEME_FLAGS) --minify --baseURL "$(BASE_URL)" --destination "$(abspath $(PUBLIC_DIR))"

check: build
	@test -s $(PUBLIC_DIR)/index.html || (echo "Missing built example site index"; exit 1)
	@test -s $(PUBLIC_DIR)/index.xml || (echo "Missing built example site RSS"; exit 1)
	@echo "Example site check passed."

serve:
	$(HUGO) server --source $(SITE_DIR) $(HUGO_THEME_FLAGS) --baseURL "$(BASE_URL)"

clean:
	rm -rf $(PUBLIC_DIR) exampleSite/resources/_gen resources/_gen
	rm -f .hugo_build.lock exampleSite/.hugo_build.lock

help:
	@echo "make all / make build  - build the example site into $(PUBLIC_DIR)"
	@echo "make check             - build and check required output files"
	@echo "make serve             - run the local Hugo server"
	@echo "make clean             - remove generated output"
