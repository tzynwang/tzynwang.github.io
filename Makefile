# install packages without changing lockfile
.PHONY: i
i:
	npm ci

BIN := node node_modules/.bin

.PHONY: start
start:
	$(BIN)/astro dev

.PHONY: build
build:
	$(BIN)/astro build

.PHONY: preview
preview:
	$(BIN)/astro preview

NEW_POST_PATH := src/content
YEAR := $(shell date +%Y)
YMD := $(shell date +%F)
DATE := $(shell date +%T)

# create new .md in <root>/src/content/(YEAR) folder
# syntax: make new post=<article name>
.PHONY: new
new:
	@echo "---" >> $(NEW_POST_PATH)/$(YEAR)/$(post).md
	@echo "title: $(post)" >> $(NEW_POST_PATH)/$(YEAR)/$(post).md
	@echo "date: $(YMD) $(DATE)" >> $(NEW_POST_PATH)/$(YEAR)/$(post).md
	@echo "tag:" >> $(NEW_POST_PATH)/$(YEAR)/$(post).md
	@echo "- []" >> $(NEW_POST_PATH)/$(YEAR)/$(post).md
	@echo "banner: " >> $(NEW_POST_PATH)/$(YEAR)/$(post).md
	@echo "summary: " >> $(NEW_POST_PATH)/$(YEAR)/$(post).md
	@echo "draft: " >> $(NEW_POST_PATH)/$(YEAR)/$(post).md
	@echo "---" >> $(NEW_POST_PATH)/$(YEAR)/$(post).md
	mkdir -p public/$(YEAR)/$(post)
