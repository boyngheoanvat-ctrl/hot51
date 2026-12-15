SDK := $(shell xcrun --sdk iphoneos --show-sdk-path)
CC := xcrun --sdk iphoneos clang

.PHONY: all clean
all: dist/RoomPreview.dylib

dist/RoomPreview.dylib: RoomPreview.m RoomPreview.h
	mkdir -p dist
	$(CC) -arch arm64 -isysroot "$(SDK)" -miphoneos-version-min=15.0 -fobjc-arc -Wall -Wextra -dynamiclib -framework UIKit -install_name @rpath/RoomPreview.dylib RoomPreview.m -o $@

clean:
	rm -rf dist
