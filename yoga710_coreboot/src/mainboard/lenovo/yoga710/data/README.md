# Data Files for Lenovo Yoga 710

## VBT (Video BIOS Table)

Place the extracted VBT binary as `vbt.bin` in this directory.

The VBT was extracted from the original BIOS using:
```bash
# Using UEFITool to extract the VBT from the BIOS image
# Or from a running system:
cat /sys/kernel/debug/dri/0/i915_vbt > vbt.bin
```

The VBT contains panel timing and configuration data required for the
integrated graphics to properly initialize the display.

## Other Data Files

- `vbt.bin` - Video BIOS Table (required for display)
