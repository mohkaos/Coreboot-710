#!/bin/bash
# Yoga 710 EC Setup Script
# Based on Ghidra reverse engineering of stock BIOS

YOGA710_DIR="$HOME/coreboot-710/coreboot/src/mainboard/lenovo/yoga710"

echo "=== Creating EC files for Yoga 710 ==="

# Create ec.h
cat > "$YOGA710_DIR/ec.h" << 'ECHEADER'
/* SPDX-License-Identifier: GPL-2.0-only */
#ifndef YOGA710_EC_H
#define YOGA710_EC_H

void ec_init(void);
void ec_prepare_for_os(void);

#endif
ECHEADER

echo "Created ec.h"

# Create ec.c
cat > "$YOGA710_DIR/ec.c" << 'ECCODE'
/* SPDX-License-Identifier: GPL-2.0-only */
/* Lenovo Yoga 710 PS2 controller init - Based on Ghidra RE of stock BIOS */

#include <arch/io.h>
#include <console/console.h>
#include <delay.h>
#include <stdint.h>
#include "ec.h"

#define PS2_DATA    0x60
#define PS2_CMD     0x64
#define PS2_STATUS  0x64

#define PS2_CMD_READ_CCB      0x20
#define PS2_CMD_WRITE_CCB     0x60
#define PS2_CMD_DISABLE_AUX   0xA7
#define PS2_CMD_ENABLE_AUX    0xA8
#define PS2_CMD_SELF_TEST     0xAA
#define PS2_CMD_TEST_KBD      0xAB
#define PS2_CMD_DISABLE_KBD   0xAD
#define PS2_CMD_ENABLE_KBD    0xAE

#define PS2_STS_OBF     0x01
#define PS2_STS_IBF     0x02

#define CCB_KBD_INT     0x01
#define CCB_KBD_DIS     0x10
#define CCB_XLAT        0x40

#define PS2_TIMEOUT_US  50000

static int ps2_wait_ibf_clear(void)
{
    int timeout = PS2_TIMEOUT_US;
    while ((inb(PS2_STATUS) & PS2_STS_IBF) && timeout > 0) {
        udelay(1);
        timeout--;
    }
    return timeout > 0 ? 0 : -1;
}

static int ps2_wait_obf_set(void)
{
    int timeout = PS2_TIMEOUT_US;
    while (!(inb(PS2_STATUS) & PS2_STS_OBF) && timeout > 0) {
        udelay(1);
        timeout--;
    }
    return timeout > 0 ? 0 : -1;
}

static int ps2_cmd(uint8_t cmd)
{
    if (ps2_wait_ibf_clear() < 0) return -1;
    outb(cmd, PS2_CMD);
    return 0;
}

static int ps2_write_data(uint8_t data)
{
    if (ps2_wait_ibf_clear() < 0) return -1;
    outb(data, PS2_DATA);
    return 0;
}

static int ps2_read_data(void)
{
    if (ps2_wait_obf_set() < 0) return -1;
    return inb(PS2_DATA);
}

static void ps2_flush(void)
{
    int timeout = 100;
    while ((inb(PS2_STATUS) & PS2_STS_OBF) && timeout-- > 0) {
        inb(PS2_DATA);
        udelay(100);
    }
}

void ec_init(void)
{
    int ccb, response;
    
    printk(BIOS_INFO, "EC: PS/2 controller init\n");
    
    /* Disable keyboard and aux port */
    ps2_cmd(PS2_CMD_DISABLE_KBD);
    ps2_cmd(PS2_CMD_DISABLE_AUX);
    ps2_flush();
    
    /* Self-test */
    ps2_cmd(PS2_CMD_SELF_TEST);
    response = ps2_read_data();
    printk(BIOS_DEBUG, "EC: Self-test = 0x%02x\n", response);
    
    /* Read and modify CCB */
    ps2_cmd(PS2_CMD_READ_CCB);
    ccb = ps2_read_data();
    if (ccb < 0) ccb = 0x65;
    printk(BIOS_DEBUG, "EC: CCB = 0x%02x\n", ccb);
    
    /* Set translation, enable interrupt, clear disable bit */
    ccb |= CCB_XLAT | CCB_KBD_INT;
    ccb &= ~CCB_KBD_DIS;
    
    ps2_cmd(PS2_CMD_WRITE_CCB);
    ps2_write_data(ccb);
    
    /* Test keyboard interface */
    ps2_cmd(PS2_CMD_TEST_KBD);
    response = ps2_read_data();
    printk(BIOS_DEBUG, "EC: KBD test = 0x%02x\n", response);
    
    /* Enable ports */
    ps2_cmd(PS2_CMD_ENABLE_AUX);
    ps2_cmd(PS2_CMD_ENABLE_KBD);
    
    printk(BIOS_INFO, "EC: Init complete\n");
}

void ec_prepare_for_os(void)
{
    int ccb;
    
    printk(BIOS_INFO, "EC: Preparing for OS\n");
    
    /* Disable keyboard for clean handoff */
    ps2_cmd(PS2_CMD_DISABLE_KBD);
    
    /* Set disable bit in CCB so Linux re-inits cleanly */
    ps2_cmd(PS2_CMD_READ_CCB);
    ccb = ps2_read_data();
    if (ccb < 0) ccb = 0x65;
    
    ccb |= CCB_KBD_DIS;
    ps2_cmd(PS2_CMD_WRITE_CCB);
    ps2_write_data(ccb);
    ps2_flush();
    
    printk(BIOS_INFO, "EC: Ready for OS\n");
}
ECCODE

echo "Created ec.c"

# Check if Makefile.mk needs ec.c
if grep -q "ec.c" "$YOGA710_DIR/Makefile.mk"; then
    echo "ec.c already in Makefile.mk"
else
    echo 'ramstage-y += ec.c' >> "$YOGA710_DIR/Makefile.mk"
    echo "Added ec.c to Makefile.mk"
fi

# Show current mainboard.c
echo ""
echo "=== Current mainboard.c ==="
cat "$YOGA710_DIR/mainboard.c"

echo ""
echo "=== Files created ==="
ls -la "$YOGA710_DIR/ec."*

echo ""
echo "=== Next step ==="
echo "Edit mainboard.c to add:"
echo '  #include "ec.h"'
echo "  and call ec_init() in mainboard_enable()"
