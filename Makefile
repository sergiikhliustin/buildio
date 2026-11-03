SHELL := /bin/zsh
.SHELLFLAGS := -e -o pipefail -c

.PHONY: bootstrap setup_git_hooks resolve lint build prepare_dev prepare_release

bootstrap:
	brew bundle install
	$(MAKE) setup_git_hooks

setup_git_hooks:
	@mkdir -p .git/hooks
	@printf '#!/bin/sh\nexec ./Scripts/lint.sh\n' > .git/hooks/pre-commit
	@chmod +x .git/hooks/pre-commit

resolve:
	xcodebuild -resolvePackageDependencies -workspace Buildio.xcworkspace -scheme Buildio

lint:
	./Scripts/lint.sh

build:
	xcodebuild -workspace Buildio.xcworkspace -scheme Buildio -destination 'generic/platform=iOS Simulator' build

prepare_dev: resolve

prepare_release: resolve
