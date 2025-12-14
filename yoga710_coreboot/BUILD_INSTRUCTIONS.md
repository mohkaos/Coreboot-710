# Lenovo Yoga 710 Coreboot Build Instructions

## Prerequisites

### 1. Clone coreboot
```bash
git clone https://review.coreboot.org/coreboot.git
cd coreboot
git submodule update --init --recursive
```

### 2. Build toolchain
```bash
make crossgcc-i386 CPUS=$(nproc)
```

### 3. Install this mainboard
```bash
# Copy the yoga710 directory to coreboot source
cp -r yoga710_coreboot/src/mainboard/lenovo/yoga710 src/mainboard/lenovo/

# Copy the EC driver
cp -r yoga710_coreboot/src/ec/lenovo/it8350 src/ec/lenovo/

# Add to Lenovo Kconfig (edit src/mainboard/lenovo/Kconfig)
# Add: source "src/mainboard/lenovo/yoga710/Kconfig"

# Add to Lenovo Kconfig.name (edit src/mainboard/lenovo/Kconfig.name)  
# Add: source "src/mainboard/lenovo/yoga710/Kconfig.name"

# Add EC to src/ec/lenovo/Kconfig
# Add: source "src/ec/lenovo/it8350/Kconfig"
```

### 4. Get Intel FSP
```bash
# Clone Intel FSP repository
git clone https://github.com/IntelFsp/FSP.git

# Copy Kaby Lake FSP binaries
cp FSP/KabylakeFspBinPkg/Fsp.fd 3rdparty/fsp/KabylakeFspBinPkg/
```

### 5. Add required blobs

#### VBT (Video BIOS Table)
```bash
# Copy the extracted VBT
cp yoga710_vbt.bin src/mainboard/lenovo/yoga710/data/vbt.bin
```

#### SPD Data
**NOT NEEDED** - Yoga 710 has a user-upgradeable SO-DIMM slot.
The FSP reads SPD directly from the memory module's EEPROM via SMBus (address 0x50).
This means any DDR4 SO-DIMM should work automatically!

## Configuration

### Run menuconfig
```bash
make menuconfig
```

### Required settings:
```
Mainboard --->
    Mainboard vendor (Lenovo)
    Mainboard model (Yoga 710-14IKB)

Chipset --->
    [*] Add Intel FSP-M binary
        (3rdparty/fsp/KabylakeFspBinPkg/Fsp.fd) Intel FSP-M firmware
    [*] Add Intel FSP-S binary
        (3rdparty/fsp/KabylakeFspBinPkg/Fsp.fd) Intel FSP-S firmware

Devices --->
    Graphics initialization (Run VGA Option ROMs)  
        or
    Graphics initialization (Use libgfxinit)
    [*] Add a Video BIOS Table (VBT)
        (src/mainboard/lenovo/yoga710/data/vbt.bin) VBT binary path

Payload --->
    Add a payload (SeaBIOS)  # For initial testing
        or
    Add a payload (Tianocore coreboot payload)  # For UEFI
```

## Build

```bash
make -j$(nproc)
```

Output: `build/coreboot.rom`

## Flash

### Create combined image with neutered ME
```bash
# Start with your neutered BIOS
cp yoga710_max_neutered.bin yoga710_coreboot_full.bin

# Replace BIOS region with coreboot
# Use ifdtool to inject coreboot.rom into the BIOS region
./build/util/ifdtool/ifdtool -i bios:build/coreboot.rom yoga710_coreboot_full.bin
mv yoga710_coreboot_full.bin.new yoga710_coreboot_full.bin
```

### Flash using external programmer
```bash
# IMPORTANT: Make a backup first!
sudo flashrom -p ch341a_spi -r backup_before_coreboot.bin

# Verify backup
sudo flashrom -p ch341a_spi -v backup_before_coreboot.bin

# Flash coreboot
sudo flashrom -p ch341a_spi -w yoga710_coreboot_full.bin
```

## Testing Checklist

### Phase 1: Basic Boot
- [ ] Power on
- [ ] Serial console output (if configured)
- [ ] Display initialization
- [ ] SeaBIOS/Tianocore prompt
- [ ] Boot to Linux

### Phase 2: Hardware
- [ ] Keyboard
- [ ] Touchpad
- [ ] Touchscreen
- [ ] Display brightness
- [ ] Audio (speakers/headphones)
- [ ] WiFi
- [ ] USB ports
- [ ] Battery status

### Phase 3: Power Management
- [ ] Suspend/Resume (S3)
- [ ] Lid switch
- [ ] Power button
- [ ] Fan control

## Troubleshooting

### No display output
- Verify VBT is correctly included
- Try with VGA Option ROMs instead of libgfxinit
- Check GPIO configuration for eDP

### Keyboard not working
- EC communication issue
- Check EC driver initialization

### Boot loop
- Memory configuration issue
- Verify SPD data matches installed memory

### System hangs during boot
- Check FSP version matches CPU stepping
- Verify ME is properly neutered

## Files Included

```
src/mainboard/lenovo/yoga710/
├── Kconfig              # Build configuration
├── Kconfig.name         # Board selection menu
├── Makefile.inc         # Build rules
├── board_info.txt       # Board metadata
├── devicetree.cb        # Device configuration
├── gpio.h               # GPIO definitions
├── gpio.c               # GPIO initialization
├── hda_verb.c           # Audio codec verbs (ALC236)
├── ramstage.c           # Main initialization
├── romstage.c           # Memory init
├── data/
│   └── vbt.bin          # Video BIOS Table (add this)
└── spd/
    └── *.spd.hex        # Memory SPD data (add this)

src/ec/lenovo/it8350/
├── Kconfig              # EC configuration
├── Makefile.inc         # Build rules
├── chip.h               # Device tree integration
├── ec.h                 # Register definitions
└── ec.c                 # EC driver
```

## Hardware Reference

| Component | Details |
|-----------|---------|
| CPU | Intel Core i5-7200U (Kaby Lake-U) |
| PCH | Sunrise Point-LP |
| Memory | DDR4-2133 Dual Channel (soldered) |
| Audio | Realtek ALC236 |
| EC | ITE IT8350 |
| WiFi | Intel 8260 (PCIe) |
| Touchpad | Synaptics SYNA2393 @ I2C0:0x5c |
| Touchscreen | Synaptics SYNA7501 @ I2C1 |
| Graphics | Intel HD 620 |

## Qubes OS / Virtualization Support

This build has full virtualization support enabled:

| Feature | Status | Notes |
|---------|--------|-------|
| **VT-x (VMX)** | ✅ Enabled | CPU virtualization for Xen |
| **VT-d (IOMMU)** | ✅ Enabled | Device passthrough & isolation |
| **X2APIC** | ✅ Enabled | Interrupt remapping |
| **DMA Protection** | ✅ Enabled | Security against DMA attacks |

### Qubes OS Compatibility

The i5-7200U CPU fully supports Qubes OS requirements:
- Intel VT-x with EPT (Extended Page Tables)
- Intel VT-d for IOMMU (required for sys-net/sys-usb isolation)
- Intel TXT (Trusted Execution Technology) - optional

### Verify After Boot

```bash
# Check VT-x
cat /proc/cpuinfo | grep vmx

# Check VT-d/IOMMU
dmesg | grep -i iommu
cat /sys/class/iommu/*/type

# In Qubes dom0
xl dmesg | grep -i vt-d
xl dmesg | grep -i iommu
```

### Recommended Qubes Configuration

For maximum security with this hardware:
- Use sys-usb for USB controller isolation
- Use sys-net for WiFi isolation (Intel 8260 can be passed through)
- Enable IOMMU strict mode in Xen: `iommu=force`
