
PROTO_DIR := $(shell pwd)/../discord_backend/proto
OUT_DIR := lib/data/api/gen/protobuf

protoc_clean:
	rm -rf $(OUT_DIR)/*

protoc: protoc_clean
	mkdir -p $(OUT_DIR)
	find $(PROTO_DIR) -name "*.proto" -exec protoc --dart_out=grpc:$(OUT_DIR) -I$(PROTO_DIR) {} +
