/* SPDX-License-Identifier: GPL-2.0-only */

#include "gpio.h"
/*
 * Lenovo Yoga 710-14IKB (80V4) GPIO Configuration
 * 
 * Generated from actual hardware dump via inteltool -g
 * Hardware: Intel Core i5-7200U (Kaby Lake), Sunrise Point-LP PCH
 * 
 * Key pins:
 *   - GPP_E7:  Touchpad interrupt (APIC routed, active low)
 *   - GPP_C18: I2C1_SDA (touchpad data)
 *   - GPP_C19: I2C1_SCL (touchpad clock)
 *   - GPP_A1-A6: LPC bus to EC
 */

#include <soc/gpio.h>

/* Pad configuration from hardware dump */
static const struct pad_config gpio_table[] = {

	/* ------- GPIO Community 0: GPP_A, GPP_B ------- */

	/* GPP_A - LPC Interface to EC */
	PAD_CFG_NF(GPP_A0, NONE, DEEP, NF1),		/* RCIN# */
	PAD_CFG_NF(GPP_A1, UP_20K, DEEP, NF1),		/* LAD0 */
	PAD_CFG_NF(GPP_A2, UP_20K, DEEP, NF1),		/* LAD1 */
	PAD_CFG_NF(GPP_A3, UP_20K, DEEP, NF1),		/* LAD2 */
	PAD_CFG_NF(GPP_A4, UP_20K, DEEP, NF1),		/* LAD3 */
	PAD_CFG_NF(GPP_A5, NONE, DEEP, NF1),		/* LFRAME# */
	PAD_CFG_NF(GPP_A6, NONE, DEEP, NF1),		/* SERIRQ */
	PAD_CFG_GPI(GPP_A7, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_NF(GPP_A8, NONE, DEEP, NF1),		/* CLKRUN# */
	PAD_CFG_NF(GPP_A9, NONE, DEEP, NF1),		/* CLKOUT_LPC0 */
	PAD_CFG_GPI(GPP_A10, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A11, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A12, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A13, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A14, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A15, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A16, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A17, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A18, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A19, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A20, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A21, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A22, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_A23, NONE, DEEP),		/* GPIO - unused */

	/* GPP_B - Clock Requests, Platform Reset, Speaker */
	PAD_CFG_GPI(GPP_B0, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_B1, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_B2, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_B3, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_B4, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_NF(GPP_B5, NONE, DEEP, NF1),		/* SRCCLKREQ0# - GPU */
	PAD_CFG_NF(GPP_B6, NONE, DEEP, NF1),		/* SRCCLKREQ1# - SSD */
	PAD_CFG_NF(GPP_B7, NONE, DEEP, NF1),		/* SRCCLKREQ2# - WLAN */
	PAD_CFG_NF(GPP_B8, NONE, DEEP, NF1),		/* SRCCLKREQ3# - Card Reader */
	PAD_CFG_GPI(GPP_B9, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_B10, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_B11, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_B12, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_NF(GPP_B13, NONE, DEEP, NF1),		/* PLTRST# */
	PAD_CFG_NF(GPP_B14, NONE, DEEP, NF1),		/* SPKR */
	PAD_CFG_GPI(GPP_B15, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_B16, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPO(GPP_B17, 0, DEEP),			/* GPIO - output low */
	PAD_CFG_GPI_SCI(GPP_B18, UP_20K, DEEP, EDGE_SINGLE, INVERT),  /* EC SCI */
	PAD_CFG_GPI(GPP_B19, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_B20, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPO(GPP_B21, 0, PLTRST),		/* GPIO - output low */
	PAD_CFG_GPI(GPP_B22, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_B23, NONE, DEEP),		/* GPIO - unused */

	/* ------- GPIO Community 1: GPP_C, GPP_D, GPP_E ------- */

	/* GPP_C - SMBus, I2C, UART */
	PAD_CFG_NF(GPP_C0, NONE, DEEP, NF1),		/* SMBCLK */
	PAD_CFG_NF(GPP_C1, NONE, DEEP, NF1),		/* SMBDATA */
	PAD_CFG_GPI(GPP_C2, NONE, DEEP),		/* GPIO */
	PAD_CFG_NF(GPP_C3, NONE, DEEP, NF1),		/* SML0CLK */
	PAD_CFG_NF(GPP_C4, NONE, DEEP, NF1),		/* SML0DATA */
	PAD_CFG_GPI(GPP_C5, NONE, DEEP),		/* GPIO - unused */
	/* GPP_C6, GPP_C7 - RESERVED (not configurable) */
	PAD_CFG_GPI(GPP_C8, NONE, DEEP),		/* GPIO */
	PAD_CFG_GPI(GPP_C9, NONE, DEEP),		/* GPIO */
	PAD_CFG_GPI(GPP_C10, NONE, DEEP),		/* GPIO */
	PAD_CFG_GPI(GPP_C11, UP_20K, DEEP),		/* GPIO */
	PAD_CFG_GPO(GPP_C12, 0, DEEP),			/* GPIO - output */
	PAD_CFG_GPO(GPP_C13, 0, DEEP),			/* GPIO - output */
	PAD_CFG_GPO(GPP_C14, 0, PLTRST),		/* GPIO - output */
	PAD_CFG_GPI_SCI(GPP_C15, NONE, PLTRST, LEVEL, INVERT),  /* GPIO - SCI */
	PAD_CFG_NF(GPP_C16, NONE, DEEP, NF1),		/* I2C0_SDA - Sensors */
	PAD_CFG_NF(GPP_C17, NONE, DEEP, NF1),		/* I2C0_SCL - Sensors */
	PAD_CFG_NF(GPP_C18, NONE, DEEP, NF1),		/* I2C1_SDA - TOUCHPAD */
	PAD_CFG_NF(GPP_C19, NONE, DEEP, NF1),		/* I2C1_SCL - TOUCHPAD */
	PAD_CFG_NF(GPP_C20, NONE, DEEP, NF1),		/* UART2_RXD */
	PAD_CFG_NF(GPP_C21, NONE, DEEP, NF1),		/* UART2_TXD */
	PAD_CFG_NF(GPP_C22, NONE, DEEP, NF1),		/* UART2_RTS# */
	PAD_CFG_GPI(GPP_C23, NONE, DEEP),		/* GPIO - unused */

	/* GPP_D - ISH I2C, GPIO */
	PAD_CFG_GPI(GPP_D0, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D1, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D2, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D3, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D4, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_NF(GPP_D5, NONE, DEEP, NF1),		/* ISH_I2C0_SDA */
	PAD_CFG_NF(GPP_D6, NONE, DEEP, NF1),		/* ISH_I2C0_SCL */
	PAD_CFG_GPI(GPP_D7, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D8, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D9, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D10, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D11, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D12, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D13, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D14, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D15, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D16, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D17, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D18, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D19, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D20, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D21, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D22, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_D23, NONE, DEEP),		/* GPIO - unused */

	/* GPP_E - Display, USB OC, SATA */
	PAD_CFG_GPI(GPP_E0, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_E1, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_E2, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_E3, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_E4, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_NF(GPP_E5, NONE, DEEP, NF1),		/* GPIO - NF1 mode */
	PAD_CFG_GPI(GPP_E6, NONE, DEEP),		/* GPIO - unused */
	/* GPP_E7 - TOUCHPAD INTERRUPT - Critical! */
	PAD_CFG_GPI_APIC_LOW(GPP_E7, NONE, PLTRST),	/* TOUCHPAD IRQ - Active Low, APIC */
	PAD_CFG_GPI(GPP_E8, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_E9, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_E10, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_E11, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_E12, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_E13, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_NF(GPP_E14, NONE, DEEP, NF1),		/* DDPC_HPD1 - USB-C DP */
	PAD_CFG_GPI(GPP_E15, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI_SCI(GPP_E16, UP_20K, PLTRST, EDGE_SINGLE, INVERT),  /* GPIO - SCI */
	PAD_CFG_NF(GPP_E17, NONE, DEEP, NF1),		/* EDP_HPD - eDP Hot Plug */
	PAD_CFG_GPI(GPP_E18, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_E19, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_NF(GPP_E20, NONE, DEEP, NF1),		/* DDPC_CTRLCLK */
	PAD_CFG_NF(GPP_E21, NONE, DEEP, NF1),		/* DDPC_CTRLDATA */
	PAD_CFG_GPI(GPP_E22, NONE, DEEP),		/* GPIO - unused */
	PAD_CFG_GPI(GPP_E23, NONE, DEEP),		/* GPIO - unused */

	/* ------- GPIO Community 2: GPD (Power Management) ------- */

	PAD_CFG_NF(GPD0, NONE, PWROK, NF1),		/* BATLOW# */
	PAD_CFG_NF(GPD1, NONE, PWROK, NF1),		/* ACPRESENT */
	PAD_CFG_GPI(GPD2, NONE, DEEP),			/* GPIO - LAN_WAKE# unused */
	PAD_CFG_NF(GPD3, UP_20K, PWROK, NF1),		/* PWRBTN# */
	PAD_CFG_NF(GPD4, NONE, PWROK, NF1),		/* SLP_S3# */
	PAD_CFG_NF(GPD5, NONE, PWROK, NF1),		/* SLP_S4# */
	PAD_CFG_NF(GPD6, NONE, DEEP, NF1),		/* SLP_A# */
	PAD_CFG_GPI(GPD7, NONE, DEEP),			/* GPIO - unused */
	PAD_CFG_NF(GPD8, NONE, PWROK, NF1),		/* SUSCLK */
	PAD_CFG_NF(GPD9, NONE, DEEP, NF1),		/* SLP_WLAN# */
	PAD_CFG_NF(GPD10, NONE, DEEP, NF1),		/* SLP_S5# */
	PAD_CFG_GPI(GPD11, NONE, DEEP),			/* GPIO - unused */

	/* ------- GPIO Community 3: GPP_F, GPP_G ------- */

	/* GPP_F - All unused GPIO */
	PAD_CFG_GPI(GPP_F0, NONE, DEEP),
	PAD_CFG_GPI(GPP_F1, NONE, DEEP),
	PAD_CFG_GPI(GPP_F2, NONE, DEEP),
	PAD_CFG_GPI(GPP_F3, NONE, DEEP),
	PAD_CFG_GPI(GPP_F4, NONE, DEEP),
	PAD_CFG_GPI(GPP_F5, NONE, DEEP),
	PAD_CFG_GPI(GPP_F6, NONE, DEEP),
	PAD_CFG_GPI(GPP_F7, NONE, DEEP),
	PAD_CFG_GPI(GPP_F8, NONE, DEEP),
	PAD_CFG_GPI(GPP_F9, NONE, DEEP),
	PAD_CFG_GPI(GPP_F10, NONE, DEEP),
	PAD_CFG_GPI(GPP_F11, NONE, DEEP),
	PAD_CFG_GPI(GPP_F12, NONE, DEEP),
	PAD_CFG_GPI(GPP_F13, NONE, DEEP),
	PAD_CFG_GPI(GPP_F14, NONE, DEEP),
	PAD_CFG_GPI(GPP_F15, NONE, DEEP),
	PAD_CFG_GPI(GPP_F16, NONE, DEEP),
	PAD_CFG_GPI(GPP_F17, NONE, DEEP),
	PAD_CFG_GPI(GPP_F18, NONE, DEEP),
	PAD_CFG_GPI(GPP_F19, NONE, DEEP),
	PAD_CFG_GPI(GPP_F20, NONE, DEEP),
	PAD_CFG_GPI(GPP_F21, NONE, DEEP),
	PAD_CFG_GPI(GPP_F22, NONE, DEEP),
	PAD_CFG_GPI(GPP_F23, NONE, DEEP),

	/* GPP_G - All unused GPIO (SD Card interface not used) */
	PAD_CFG_GPI(GPP_G0, NONE, DEEP),
	PAD_CFG_GPI(GPP_G1, NONE, DEEP),
	PAD_CFG_GPI(GPP_G2, NONE, DEEP),
	PAD_CFG_GPI(GPP_G3, NONE, DEEP),
	PAD_CFG_GPI(GPP_G4, NONE, DEEP),
	PAD_CFG_GPI(GPP_G5, NONE, DEEP),
	PAD_CFG_GPI(GPP_G6, NONE, DEEP),
	PAD_CFG_GPI(GPP_G7, NONE, DEEP),
};

void mainboard_configure_gpios(void)
{
	gpio_configure_pads(gpio_table, ARRAY_SIZE(gpio_table));
}
