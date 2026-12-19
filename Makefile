LDFLAGS ?= -ldflags "-s -w"

ARGS = $(filter-out $@,$(MAKECMDGOALS))

%:
	@:

all: run

run:
	go run $(LDFLAGS) . $(ARGS)

build:
	go build $(LDFLAGS) -o xckit .

fmt:
	@go fmt ./...

test:
	@go test -v ./...

lint:
	@golangci-lint run

clean:
	@rm -f xckit

install: build
	@mv xckit $(GOPATH)/bin/ || mv xckit /usr/local/bin/

.PHONY: all run build fmt test lint clean install