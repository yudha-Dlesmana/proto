.PHONY: generate

PROTOS := $(shell find . -name '*.proto' -not -path './.git/*' | sed 's|^\./||')

generate: ## regenerate the Go code from the .proto files
	protoc -I. \
		--go_out=. --go_opt=paths=source_relative \
		--go-grpc_out=. --go-grpc_opt=paths=source_relative \
		$(PROTOS)