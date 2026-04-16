SCHEME  = MacPomodoro
PROJECT = MacPomodoro.xcodeproj
OUTDIR  = build

.PHONY: build run clean install regen

build:
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) \
		-configuration Release \
		CONFIGURATION_BUILD_DIR=./$(OUTDIR) \
		build 2>&1 | grep -E "error:|warning:|BUILD SUCCEEDED|BUILD FAILED"

run: build
	open $(OUTDIR)/$(SCHEME).app

install: build
	cp -R $(OUTDIR)/$(SCHEME).app /Applications/

clean:
	rm -rf $(OUTDIR)

regen:
	xcodegen
