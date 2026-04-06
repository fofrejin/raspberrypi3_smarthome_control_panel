################################################################################
#
# Raspberry Pi 3 Basic Project
#
# Wrapper Makefile for building with Buildroot as an external tree.
#
# Usage:
#   make defconfig     - Configure with raspberrypi3_basic_defconfig
#   make               - Build the image
#   make menuconfig    - Open interactive config menu
#   make savedefconfig - Save current config back to configs/
#   make clean         - Remove output directory
#
################################################################################

BUILDROOT_DIR ?= /home/stelfer/git/buildroot
OUTPUT_DIR    ?= $(CURDIR)/output
EXTERNAL_DIR  := $(CURDIR)
DEFCONFIG     := raspberrypi3_basic_defconfig

# Default target: build everything
all:
	$(MAKE) -C $(BUILDROOT_DIR) O=$(OUTPUT_DIR) BR2_EXTERNAL=$(EXTERNAL_DIR) all

# Pass all other targets through to buildroot
%:
	$(MAKE) -C $(BUILDROOT_DIR) O=$(OUTPUT_DIR) BR2_EXTERNAL=$(EXTERNAL_DIR) $@

defconfig:
	$(MAKE) -C $(BUILDROOT_DIR) O=$(OUTPUT_DIR) BR2_EXTERNAL=$(EXTERNAL_DIR) $(DEFCONFIG)

flash:
	sudo dd if=$(OUTPUT_DIR)/images/sdcard.img of=$(OUTPUT_DEV) bs=4M status=progress conv=fsync

clean:
	rm -rf $(OUTPUT_DIR)

.PHONY: all defconfig flash clean
