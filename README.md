# Raspberry Pi 3 Smart Home Control Panel

It uses Buildroot's `BR2_EXTERNAL` mechanism — the project is fully self-contained under `raspberrypi3_basic` and delegates to the Buildroot source at `buildroot`. All board file paths in the defconfig reference `$(BR2_EXTERNAL_RASPBERRYPI3_BASIC_PATH)/...` so they resolve correctly at build time.

## Common Workflow

| Command | Description |
|---------|-------------|
| `make defconfig` | Apply the defconfig (first-time setup) |
| `make` | Build everything; output lands in `output/` |
| `make menuconfig` | Interactive config editor |
| `make savedefconfig` | Save changes back to `configs/raspberrypi3_basic_defconfig` |
