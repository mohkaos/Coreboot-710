# SPD Data for Lenovo Yoga 710

The Yoga 710 uses soldered DDR4 memory (memory-down configuration).

## Memory Specifications (from MCHBAR analysis)

- Type: DDR4
- Speed: 2133 MT/s
- Configuration: Dual Channel
- Timing: CL15-15-15 (approximate)

## Obtaining SPD Data

For memory-down configurations, you need to create an SPD binary that matches
the actual memory installed. Options:

### Option 1: Use dmidecode (if Linux boots)
```bash
sudo dmidecode -t 17
```

### Option 2: Decode from MCHBAR
The MCHBAR dump contains timing information that can be used to construct SPD.

### Option 3: Use a generic DDR4-2133 SPD
For initial testing, a generic DDR4-2133 SPD from a similar Samsung/SK Hynix/Micron
module may work.

## File Format

Place the SPD binary as `samsung_ddr4_8gb.spd.hex` (hex format) in this directory.

Example hex format (512 bytes for DDR4):
```
23 11 0C 03 45 21 00 08 00 60 00 03 02 0B 80 00
...
```

## References

- JEDEC DDR4 SPD Specification
- coreboot documentation: doc/spd/README
