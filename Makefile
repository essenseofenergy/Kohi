.PHONY: build clean

BUILD_DIR := build

build:
	./scripts/build.sh

clean:
	rm -rf $(BUILD_DIR)
