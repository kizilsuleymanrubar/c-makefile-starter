.PHONY: all run clean debug


CC         := gcc
INCLUDES    = -I./inc
CFLAGS      = -g -Wall -Wextra -Werror


BUILD_DIR  := build
SRC_FILES := $(shell find -iname "*.c")
SRC_FILES := $(patsubst ./%, %, $(SRC_FILES))
OBJ_FILES := $(patsubst %.c, $(BUILD_DIR)/%.o, $(SRC_FILES))
HDR_FILES := $(shell find -iname "*.h")
TARGET 	   = $(BUILD_DIR)/main


all: $(TARGET)
	@

$(TARGET): $(OBJ_FILES)
	$(CC) $^ -o $@

$(BUILD_DIR)/%.o: %.c $(HDR_FILES)
	@mkdir -p $(dir $@)
	$(CC) $(INCLUDES) $(CFLAGS) -c $< -o $@

run: $(TARGET)
	@./$<

clean:
	@rm -rf $(BUILD_DIR)

debug: $(TARGET)
	@gdb -q $<
