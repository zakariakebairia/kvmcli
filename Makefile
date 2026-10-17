BINARY := kvmcli

QEMU_IMG := $(shell which qemu-img)

VERSION := $(shell git describe --tags --always --dirty)
COMMIT  := $(shell git rev-parse --short HEAD)
BUILD_DATE := $(shell date -u +%Y-%m-%dT%H:%M:%SZ)

PROJECT := github.com/zakariakebairia/kvmcli

LDFLAGS := \
	-X $(PROJECT)/cmd.Version=$(VERSION) \
	-X $(PROJECT)/cmd.Commit=$(COMMIT) \
	-X $(PROJECT)/cmd.BuildDate=$(BUILD_DATE) \
	-X $(PROJECT)/vm.QemuImgBinary=$(QEMU_IMG)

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
		-ldflags "$(LDFLAGS)" \
		-o $(BINARY) .

install: build
	@cp $(BINARY) ~/.local/bin/

clean:
	@rm -f $(BINARY)
