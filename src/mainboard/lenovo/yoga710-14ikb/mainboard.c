/* SPDX-License-Identifier: GPL-2.0-only */

#include <device/device.h>
#include <device/azalia_device.h>

const u32 pc_beep_verbs[] = {};
const u32 pc_beep_verbs_size = 0;

static const u32 alc236_verbs[] = {
	AZALIA_RESET(0x1),
	AZALIA_SUBVENDOR(0, 0x17aa3811),

	AZALIA_PIN_CFG(0, 0x12, 0x90a60140),
	AZALIA_PIN_CFG(0, 0x14, 0x90170110),
	AZALIA_PIN_CFG(0, 0x17, 0x40000000),
	AZALIA_PIN_CFG(0, 0x18, 0x411111f0),
	AZALIA_PIN_CFG(0, 0x19, 0x04a11030),
	AZALIA_PIN_CFG(0, 0x1a, 0x411111f0),
	AZALIA_PIN_CFG(0, 0x1d, 0x40600001),
	AZALIA_PIN_CFG(0, 0x1e, 0x411111f0),
	AZALIA_PIN_CFG(0, 0x21, 0x04211020),
};

struct azalia_codec mainboard_azalia_codecs[] = {
	{
		.name = "Realtek ALC236",
		.vendor_id = 0x10ec0236,
		.subsystem_id = 0x17aa3811,
		.address = 0,
		.verbs = alc236_verbs,
		.verb_count = ARRAY_SIZE(alc236_verbs),
	},
	{ }  /* terminator */
};
