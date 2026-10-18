BINARY := kvmcli

VERSION := $(or $(shell git describe --tags --always --dirty 2>/dev/null),dev)
COMMIT  := $(or $(shell git rev-parse --short HEAD 2>/dev/null),none)
BUILD_DATE := $(shell date -u +%Y-%m-%dT%H:%M:%SZ)

PROJECT := github.com/zakariakebairia/kvmcli

LDFLAGS := \
	-s -w \
	-X $(PROJECT)/cmd.Version=$(VERSION) \
	-X $(PROJECT)/cmd.Commit=$(COMMIT) \
	-X $(PROJECT)/cmd.BuildDate=$(BUILD_DATE)

.PHONY: \
	build \
	install \
	clean \

# -----------------------------------------------------------------------------
# Build
# -----------------------------------------------------------------------------

build:
	@echo "Building $(BINARY)..."
	@go build \
		-trimpath \
		-ldflags "$(LDFLAGS)" \
		-o $(BINARY) .

install: build
	@mkdir -p ~/.local/bin
	@cp $(BINARY) ~/.local/bin/

clean:
	@rm -f $(BINARY)
