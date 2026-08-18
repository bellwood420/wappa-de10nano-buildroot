#!/bin/sh
set -eu

TARGET_DIR="$1"

DTSO="board/wappa/de10nano/fpga/wappa_fpga.dtso"
DTBO="$TARGET_DIR/lib/firmware/wappa_fpga.dtbo"
DTC="$HOST_DIR/bin/dtc"

mkdir -p "$TARGET_DIR/lib/firmware"

"$DTC" -@ -I dts -O dtb \
	-o "$DTBO" \
	"$DTSO"
