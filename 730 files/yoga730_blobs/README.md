# Lenovo Yoga 730-15IKB Coreboot Port Files

**Status:** READY TO BUILD
**Date:** November 2025
**Platform:** Kaby Lake-R (i7-8550U) + Sunrise Point-LP PCH

## Flash Regions (HAP-enabled for ME disabling)

| File | Size | Description |
|------|------|-------------|
| `yoga730_descriptor_hap.bin` | 4 KB | **USE THIS** - HAP bit SET |
| `yoga730_descriptor.bin` | 4 KB | Original (ME enabled) |
| `yoga730_me.bin` | 2 MB | Intel ME firmware |
| `yoga730_bios.bin` | 6 MB | BIOS region |
| `yoga730_8MB_hap.bin` | 8 MB | Complete image with HAP |
| `yoga730_ec.bin` | 128 KB | EC firmware backup |

## Coreboot Source Files

| File | Description |
|------|-------------|
| `devicetree.cb` | Complete hardware configuration |
| `gpio.c` | GPIO config (verified from hardware) |
| `Kconfig` | Board config options |
| `Kconfig.name` | Board selection name |
| `Makefile.mk` | Build rules |
| `board_info.txt` | Board metadata |
| `romstage.c` | Memory init |
| `spd.c` | DDR4-2400 CL17 SPD blob |

## Quick Start

```bash
# 1. Clone coreboot
git clone https://review.coreboot.org/coreboot && cd coreboot
git submodule update --init --checkout

# 2. Build toolchain
make crossgcc-i386 CPUS=$(nproc)

# 3. Create board directory
mkdir -p src/mainboard/lenovo/yoga730-15ikb
cp devicetree.cb gpio.c Kconfig Kconfig.name Makefile.mk \
   board_info.txt romstage.c spd.c \
   src/mainboard/lenovo/yoga730-15ikb/

# 4. Place blobs
mkdir -p 3rdparty/blobs/mainboard/lenovo/yoga730-15ikb
cp yoga730_descriptor_hap.bin \
   3rdparty/blobs/mainboard/lenovo/yoga730-15ikb/descriptor.bin
cp yoga730_me.bin \
   3rdparty/blobs/mainboard/lenovo/yoga730-15ikb/me.bin

# 5. (Optional) Clean ME with me_cleaner
python3 me_cleaner.py -S -O me_cleaned.bin yoga730_me.bin
# Then use me_cleaned.bin instead of yoga730_me.bin

# 6. Configure
make menuconfig
# Select: Mainboard → Lenovo → Yoga 730-15IKB

# 7. Build
make -j$(nproc)

# 8. Flash (external programmer)
# Output: build/coreboot.rom (8MB)
```

## Hardware Summary

- **CPU:** Intel Core i7-8550U (Kaby Lake-R)
- **Memory:** 8GB DDR4-2400 soldered, CL17-17-17-39
- **EC:** ENE KB9022Q (LPC, ports 0x62/0x66)
- **Flash:** W25Q64FVSIQ (8MB)
- **Boot Guard:** DISABLED ✓

## ME Disabling

Two levels available:
1. **HAP bit** (already set in descriptor_hap.bin) - ME halts after init
2. **me_cleaner** - Removes 90% of ME code

For maximum security, use both:
```bash
python3 me_cleaner.py -S -O yoga730_me_cleaned.bin yoga730_me.bin
```
Then use `yoga730_me_cleaned.bin` as your ME blob.
