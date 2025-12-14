/* SPDX-License-Identifier: GPL-2.0-only */
/* Lenovo Yoga 710-14IKB Battery ACPI Device */

Device (BAT1)
{
    Name (_HID, EisaId ("PNP0C0A"))  /* Control Method Battery */
    Name (_UID, 1)
    Name (_PCL, Package () { _SB })  /* Power Consumer List */

    Name (BFCC, 0)  /* Battery Full Charge Capacity cache */

    Method (_STA, 0, NotSerialized)
    {
        If (^^PCI0.LPCB.EC0.OKEC)
        {
            If (^^PCI0.LPCB.EC0.BPU0)  /* Battery Present Unit 0 */
            {
                Return (0x1F)  /* Present, enabled, functioning */
            }
            Else
            {
                Return (0x0F)  /* Not present */
            }
        }
        Else
        {
            Return (0x0F)
        }
    }

    /* Battery Information Package */
    Name (PBIF, Package (0x0D)
    {
        1,              /* 0 - Power Unit (1 = mAh) */
        0xFFFFFFFF,     /* 1 - Design Capacity */
        0xFFFFFFFF,     /* 2 - Last Full Charge Capacity */
        1,              /* 3 - Battery Technology (1 = rechargeable) */
        0x39D0,         /* 4 - Design Voltage (14800 mV default) */
        0,              /* 5 - Design Capacity of Warning */
        0,              /* 6 - Design Capacity of Low */
        0x40,           /* 7 - Battery Capacity Granularity 1 */
        0x40,           /* 8 - Battery Capacity Granularity 2 */
        "L16M4PB1",     /* 9 - Model Number */
        "0001",         /* 10 - Serial Number */
        "LION",         /* 11 - Battery Type */
        "Lenovo"        /* 12 - OEM Information */
    })

    /* Invalidate Battery Info */
    Method (IVBI, 0, NotSerialized)
    {
        PBIF [1] = 0xFFFFFFFF
        PBIF [2] = 0xFFFFFFFF
        PBIF [4] = 0xFFFFFFFF
        PBIF [9] = " "
        PBIF [10] = " "
        PBIF [11] = " "
        PBIF [12] = " "
        BFCC = 0
    }

    /* Update Battery Info */
    Method (UPBI, 0, NotSerialized)
    {
        If (^^PCI0.LPCB.EC0.BPU0)
        {
            /* Design Capacity */
            Local0 = (^^PCI0.LPCB.EC0.BDC0 & 0xFFFF)
            PBIF [1] = Local0

            /* Full Charge Capacity */
            Local0 = (^^PCI0.LPCB.EC0.BFC0 & 0xFFFF)
            PBIF [2] = Local0
            BFCC = Local0

            /* Design Voltage */
            Local0 = (^^PCI0.LPCB.EC0.BDV0 & 0xFFFF)
            PBIF [4] = Local0

            /* Warning capacity = 10% of design */
            Local0 = (^^PCI0.LPCB.EC0.BDC0 & 0xFFFF)
            PBIF [5] = (Local0 / 10)

            /* Low capacity = 5% of design */
            PBIF [6] = (Local0 / 20)

            PBIF [9] = "L16M4PB1"
            PBIF [10] = "0001"
            PBIF [11] = "LION"
            PBIF [12] = "Lenovo"
        }
        Else
        {
            IVBI ()
        }
    }

    /* _BIF: Battery Information */
    Method (_BIF, 0, NotSerialized)
    {
        If (^^PCI0.LPCB.EC0.OKEC)
        {
            UPBI ()
        }
        Else
        {
            IVBI ()
        }
        Return (PBIF)
    }

    /* Battery Status Package */
    Name (PBST, Package (0x04)
    {
        0,              /* 0 - Battery state */
        0xFFFFFFFF,     /* 1 - Battery present rate */
        0xFFFFFFFF,     /* 2 - Battery remaining capacity */
        0x3D90          /* 3 - Battery present voltage */
    })

    /* Invalidate Battery Status */
    Method (IVBS, 0, NotSerialized)
    {
        PBST [0] = 0
        PBST [1] = 0xFFFFFFFF
        PBST [2] = 0xFFFFFFFF
        PBST [3] = 0x2710
    }

    /* Update Battery Status */
    Method (UPBS, 0, NotSerialized)
    {
        If (^^PCI0.LPCB.EC0.BPU0)
        {
            Local0 = 0  /* Battery state */
            Local1 = 0  /* Present rate */

            /* Check if on AC power */
            If (^^PCI0.LPCB.EC0.ADPT)
            {
                /* Check if charging (bit 1 of BST0) */
                If (((^^PCI0.LPCB.EC0.BST0 & 0x02) == 0x02))
                {
                    Local0 |= 0x02  /* Charging */
                    Local1 = (^^PCI0.LPCB.EC0.BAC0 & 0xFFFF)
                }
            }
            Else
            {
                Local0 |= 0x01  /* Discharging */
                Local1 = (^^PCI0.LPCB.EC0.BAC0 & 0xFFFF)
            }

            /* Handle negative current (two's complement) */
            Local7 = (Local1 & 0x8000)
            If ((Local7 == 0x8000))
            {
                Local1 ^= 0xFFFF
            }

            /* Remaining capacity */
            Local2 = (^^PCI0.LPCB.EC0.BRC0 & 0xFFFF)

            /* Present voltage */
            Local3 = (^^PCI0.LPCB.EC0.BPV0 & 0xFFFF)

            PBST [0] = Local0
            PBST [1] = Local1
            PBST [2] = Local2
            PBST [3] = Local3

            /* Notify if full charge capacity changed */
            If ((BFCC != ^^PCI0.LPCB.EC0.BFC0))
            {
                Notify (BAT1, 0x81)  /* Information Change */
            }
        }
        Else
        {
            IVBS ()
        }
    }

    /* _BST: Battery Status */
    Method (_BST, 0, NotSerialized)
    {
        If (^^PCI0.LPCB.EC0.OKEC)
        {
            UPBS ()
        }
        Else
        {
            IVBS ()
        }
        Return (PBST)
    }
}
