.PHONY: qemu clean

ASM=nasm

OS_NAME=shershOS

QEMU=qemu-system-i386

SRC_DIR=source
BUILD_DIR=build

$(BUILD_DIR)/$(OS_NAME).img: $(BUILD_DIR)/main.bin
	cp $(BUILD_DIR)/main.bin $(BUILD_DIR)/$(OS_NAME).img
	truncate -s 1440k $(BUILD_DIR)/$(OS_NAME).img

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BUILD_DIR)/main.bin: $(SRC_DIR)/main.asm $(BUILD_DIR)
	$(ASM) $(SRC_DIR)/main.asm -f bin -o $(BUILD_DIR)/main.bin

qemu: $(BUILD_DIR)/$(OS_NAME).img
	$(QEMU) -fda $^ -nographic

clean:
	rm -rf build
