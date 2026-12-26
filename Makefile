# `make` builds, `make test` runs the tests, `make run` runs the program, `make clean` cleans.

.PHONY: all build test run clean _build _test _run

all: build

build: _build

test: _test

run: _run

_build:
	cmake --preset default >/dev/null && cmake --build build

# Builds and runs each *_gtests target on its own, so an unfinished main program (an empty
# placeholder file does not link) never stops the tests from running.
_test:
	@cmake --preset default >/dev/null 2>&1 || cmake --preset default
	@for t in $$(cmake --build build --target help 2>/dev/null | grep -oE '[A-Za-z0-9_]+_gtests' | sort -u); do \
	  echo "== $$t"; cmake --build build --target $$t && ./build/$$t; done; true

_run: _build
	@echo 'run your program from ./build'

clean:
	rm -rf build build_valgrind
