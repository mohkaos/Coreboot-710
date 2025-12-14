/* SPDX-License-Identifier: GPL-2.0-only */
/* Lenovo Yoga 710-14IKB EC ACPI - Extracted from vendor DSDT */

/* External declarations for devices that may exist */
External (\_SB.PCI0.GFX0.DD1F, DeviceObj)
External (\_SB.LID0, DeviceObj)
External (\_SB.PCI0.LPCB.EC0.BAT1, DeviceObj)
External (\_SB.PCI0.LPCB.EC0.ACAD, DeviceObj)
External (\_SB.PCI0.RP01.PXSX, DeviceObj)
External (\_SB.WMI2, DeviceObj)

Device (EC0)
{
    Name (_HID, EisaId ("PNP0C09"))  /* Embedded Controller Device */
    Name (_GPE, 0x50)  /* General Purpose Events */
    Name (OKEC, One)
    Name (_CRS, ResourceTemplate ()
    {
        IO (Decode16, 0x0062, 0x0062, 0x01, 0x01)
        IO (Decode16, 0x0066, 0x0066, 0x01, 0x01)
    })

    Method (_STA, 0, NotSerialized)
    {
        Return (0x0F)
    }

    Method (_REG, 2, NotSerialized)
    {
        If ((Arg0 == 0x03))
        {
            OKEC = Arg1
        }
    }

    /* Memory-mapped EC region at 0xFF000800 */
    OperationRegion (ECMM, SystemMemory, 0xFF000800, 0x1000)
    Field (ECMM, AnyAcc, Lock, Preserve)
    {
        Offset (0x08),
        GC6F,   1,          /* Graphics C6 state flag */
        Offset (0x5A),
        AASD,   8,          /* Audio/adapter status */
        Offset (0x64),
        SMDM,   256,        /* SMBus data */
        Offset (0x90),
        BMFN,   72,         /* Battery manufacturer name */
        BATD,   56,         /* Battery data */
        AATL,   1,          /* AC adapter type low */
        AACL,   1,          /* AC adapter charging low */
        AAST,   1,          /* AC adapter status */
        AARW,   1,          /* AC adapter read/write */
        AAEN,   1,          /* AC adapter enable */
            ,   1,
        WKRN,   1,          /* Wake reason */
        Offset (0xA1),
            ,   1,
        VIDO,   1,          /* Video output */
        TOUP,   1,          /* Touch up */
        Offset (0xA2),
        ODTS,   8,          /* ODTS value */
        OSTY,   4,          /* OS type */
            ,   2,
        ECRD,   1,          /* EC ready flag */
        ADPT,   1,          /* AC adapter present */
        PWAK,   1,          /* Power wake */
        MWAK,   1,          /* Mouse wake */
        LWAK,   1,          /* Lid wake */
        RWAK,   1,          /* Ring wake */
        WWAK,   1,          /* WLAN wake */
        UWAK,   1,          /* USB wake */
        KWAK,   1,          /* Keyboard wake */
        TWAK,   1,          /* Timer wake */
        CCAC,   1,
        AOAC,   1,
        BLAC,   1,
        PSRC,   1,          /* Power source */
        BOAC,   1,
        LCAC,   1,
        AAAC,   1,
        ACAC,   1,
        S3ST,   1,          /* S3 state */
        S3RM,   1,          /* S3 resume */
        S4ST,   1,          /* S4 state */
        S4RM,   1,          /* S4 resume */
        S5ST,   1,          /* S5 state */
        S5RM,   1,          /* S5 resume */
        CSST,   1,          /* CS state */
        CSRM,   1,          /* CS resume */
        OSTT,   8,          /* OS type temp */
        OSST,   8,          /* OS state */
        THLT,   8,          /* Thermal limit */
        TCNL,   8,          /* Thermal control */
        MODE,   1,          /* Mode flag */
            ,   2,
        INIT,   1,          /* Init flag */
        FAN1,   1,          /* Fan 1 status */
        FAN2,   1,          /* Fan 2 status */
        FANT,   1,          /* Fan thermal */
        SKNM,   1,          /* Skin mode */
        SDTM,   8,          /* Sensor data temp */
        FSSN,   4,          /* Fan speed setting */
        FANU,   4,          /* Fan usage */
        PCVL,   6,          /* Power control value level */
        SWTO,   1,          /* Switch timeout */
        TTHR,   1,          /* Thermal throttle */
        TTHM,   1,          /* Thermal throttle mode */
        THTL,   1,          /* Thermal throttle level */
        CTDP,   1,          /* Configurable TDP */
        NPST,   5,          /* N-state */
        CTMP,   8,          /* CPU temperature */
        CTML,   8,          /* CPU thermal limit */
        SKTA,   8,          /* Skin temp A */
        SKTB,   8,          /* Skin temp B */
        SKTC,   8,          /* Skin temp C */
        Offset (0xB6),
        NTMP,   8,          /* North bridge temperature */
        APTS,   1,          /* Adapter present status */
            ,   1,
            ,   1,
            ,   1,
        CTHL,   4,          /* CPU thermal high limit */
            ,   1,
        LIDF,   1,          /* Lid flag */
        PMEE,   1,          /* PME enable */
        PWBE,   1,          /* Power button enable */
        RNGE,   1,          /* Range enable */
        BTWE,   1,          /* Bluetooth wake enable */
        Offset (0xB9),
        BRTS,   8,          /* Brightness */
        S35M,   1,          /* S3/S5 mode */
        S35S,   1,          /* S3/S5 state */
            ,   2,
        FFEN,   1,          /* FF enable */
        FFST,   1,          /* FF state */
        Offset (0xBB),
        WLAT,   1,          /* WLAN attached */
        BTAT,   1,          /* Bluetooth attached */
        WLEX,   1,          /* WLAN exist */
        BTEX,   1,          /* Bluetooth exist */
        KLSW,   1,          /* Kill switch */
        WLOK,   1,          /* WLAN OK */
        AT3G,   1,          /* 3G attached */
        EX3G,   1,          /* 3G exist */
        PJID,   8,          /* Project ID */
        CPUJ,   3,          /* CPU ID */
        CPNM,   3,          /* CPU name */
        GATY,   2,          /* GPU type */
        BOL0,   1,          /* Battery online 0 */
        BOL1,   1,          /* Battery online 1 */
            ,   2,
        BCC0,   1,          /* Battery charge complete 0 */
        BCC1,   1,          /* Battery charge complete 1 */
        Offset (0xBF),
        BPU0,   1,          /* Battery present unit 0 */
        BPU1,   1,          /* Battery present unit 1 */
            ,   2,
        BOS0,   1,          /* Battery on SMBus 0 */
        BOS1,   1,          /* Battery on SMBus 1 */
        Offset (0xC0),
        /* Battery 0 information */
        BTY0,   1,          /* Battery type */
        BAM0,   1,          /* Battery mode (mA/mW) */
        BAL0,   1,          /* Battery alarm */
            ,   1,
        BMF0,   4,          /* Battery manufacturer */
        BST0,   8,          /* Battery status */
        BRC0,   16,         /* Battery remaining capacity */
        BSN0,   16,         /* Battery serial number */
        BPV0,   16,         /* Battery present voltage */
        BDV0,   16,         /* Battery design voltage */
        BDC0,   16,         /* Battery design capacity */
        BFC0,   16,         /* Battery full charge capacity */
        GAU0,   8,          /* Gauge 0 */
        CYC0,   8,          /* Cycle count */
        BPC0,   16,         /* Battery power consumption */
        BAC0,   16,         /* Battery average current */
        BTW0,   8,          /* Battery temp warning */
        BVL0,   8,          /* Battery voltage low */
        BTM0,   8,          /* Battery time to empty */
        BAT0,   8,          /* Battery temp */
        BCG0,   16,         /* Battery charging */
        BCT0,   8,          /* Battery charge temp */
        BCI0,   8,          /* Battery charge info */
        BCM0,   8,          /* Battery charge mode */
        BOT0,   8,          /* Battery over temp */
        BSSB,   16,         /* Battery smart status */
        BOV0,   8,          /* Battery over voltage */
        BCF0,   8,          /* Battery config */
        BAD0,   8,          /* Battery address */
        BCV1,   16,         /* Battery cell voltage 1 */
        BCV2,   16,         /* Battery cell voltage 2 */
        BCV3,   16,         /* Battery cell voltage 3 */
        BCV4,   16,         /* Battery cell voltage 4 */
        Offset (0xED),
        BFCB,   16,         /* Battery full charge backup */
        Offset (0xF1),
            ,   6,
        ORRF,   1,          /* Override RF flag */
        Offset (0xF4),
        BMD0,   16,         /* Battery manufacture date */
        BACV,   16,         /* Battery actual voltage */
        BDN0,   8,          /* Battery device name */
        BTPB,   16,         /* Battery trip point */
        ATTF,   16,         /* Attention flags */
        Offset (0xFE)
    }

    /* Standard EmbeddedControl region */
    OperationRegion (ERAM, EmbeddedControl, Zero, 0xFF)
    Field (ERAM, ByteAcc, Lock, Preserve)
    {
        Offset (0x1C),
            ,   3,
        BLLV,   1,          /* Backlight level */
        Offset (0x5A),
        Offset (0x5B),
        Offset (0x5C),
        Offset (0x5D),
        ENIB,   16,         /* Enable inhibit */
        ENDD,   8,          /* Enable data */
        SMPR,   8,          /* SMBus protocol */
        SMST,   8,          /* SMBus status */
        SMAD,   8,          /* SMBus address */
        SMCM,   8,          /* SMBus command */
        SMD0,   256,        /* SMBus data block */
        BCNT,   8,          /* Byte count */
        SMAA,   24,         /* SMBus aux address */
        SMBN,   8,          /* SMBus block number */
        Offset (0x8A)
    }

    /* Clock region for throttling */
    OperationRegion (CCLK, SystemIO, 0x1810, 0x04)
    Field (CCLK, DWordAcc, NoLock, Preserve)
    {
            ,   1,
        DUTY,   3,          /* Duty cycle */
        THEN,   1,          /* Throttle enable */
        Offset (0x01),
        FTT,    1,          /* Force throttle */
            ,   8,
        TSTS,   1           /* Throttle status */
    }

    /* Extended EC RAM access region */
    OperationRegion (ECRM, EmbeddedControl, Zero, 0xFF)
    Field (ECRM, ByteAcc, Lock, Preserve)
    {
        Offset (0x5D),
        ERIB,   16,         /* Extended read index byte */
        ERBD,   8,          /* Extended read byte data */
        Offset (0xAA),
        Offset (0xAB),
        Offset (0xAD),
            ,   4,
        Offset (0xAE),
        PTVL,   4,          /* P-state value */
        Offset (0xB0),
        Offset (0xB1),
        Offset (0xB2),
        Offset (0xB3),
        Offset (0xB4),
        Offset (0xB5),
        Offset (0xBC),
        Offset (0xBD)
    }

    /* EC RAM read method */
    Mutex (FAMX, 0x00)
    Method (FANG, 1, NotSerialized)
    {
        Acquire (FAMX, 0xFFFF)
        ERIB = Arg0
        Local0 = ERBD
        Release (FAMX)
        Return (Local0)
    }

    /* EC RAM write method */
    Method (FANW, 2, NotSerialized)
    {
        Acquire (FAMX, 0xFFFF)
        ERIB = Arg0
        ERBD = Arg1
        Release (FAMX)
        Return (Arg1)
    }

    /* Throttle control */
    Method (CLCK, 1, NotSerialized)
    {
        If ((Arg0 == Zero))
        {
            THEN = Zero
            FTT = Zero
        }
        Else
        {
            DUTY = Arg0
            THEN = One
        }
        Return (THEN)
    }

    /* ==================== EC Query Methods (Hotkeys/Events) ==================== */

    /* _Q11: Brightness Up */
    Method (_Q11, 0, NotSerialized)
    {
        If (CondRefOf (\_SB.PCI0.GFX0.DD1F))
        {
            Notify (\_SB.PCI0.GFX0.DD1F, 0x87)
        }
    }

    /* _Q12: Brightness Down */
    Method (_Q12, 0, NotSerialized)
    {
        If (CondRefOf (\_SB.PCI0.GFX0.DD1F))
        {
            Notify (\_SB.PCI0.GFX0.DD1F, 0x86)
        }
    }

    /* _Q15: Lid Switch */
    Method (_Q15, 0, NotSerialized)
    {
        If (CondRefOf (\_SB.LID0))
        {
            Notify (\_SB.LID0, 0x80)
        }
    }

    /* _Q1D: Power Control */
    Method (_Q1D, 0, NotSerialized)
    {
        /* P-state change notification */
    }

    /* _Q1E: SMI Event */
    Method (_Q1E, 0, NotSerialized)
    {
        /* SMI notification */
    }

    /* _Q1F: SMI Event */
    Method (_Q1F, 0, NotSerialized)
    {
        /* SMI notification */
    }

    /* _Q24: Battery Status Change */
    Method (_Q24, 0, NotSerialized)
    {
        Sleep (1000)
        If (CondRefOf (BAT1))
        {
            Notify (BAT1, 0x80)
        }
    }

    /* _Q25: Battery Information Change */
    Method (_Q25, 0, NotSerialized)
    {
        Sleep (1000)
        If (CondRefOf (BAT1))
        {
            Notify (BAT1, 0x81)
            Sleep (1000)
            Notify (BAT1, 0x80)
        }
    }

    /* _Q37: AC Adapter Connected */
    Method (_Q37, 0, NotSerialized)
    {
        If (CondRefOf (ACAD))
        {
            Notify (ACAD, 0x80)
        }
        Sleep (1000)
        If (CondRefOf (BAT1))
        {
            Notify (BAT1, 0x80)
        }
    }

    /* _Q38: AC Adapter Disconnected */
    Method (_Q38, 0, NotSerialized)
    {
        If (CondRefOf (ACAD))
        {
            Notify (ACAD, 0x80)
        }
        Sleep (1000)
        If (CondRefOf (BAT1))
        {
            Notify (BAT1, 0x80)
        }
    }

    /* _Q40-_Q49: Wireless/Device notifications */
    Method (_Q40, 0, NotSerialized)
    {
        /* PCIe device notification - disabled until device exists */
    }

    Method (_Q41, 0, NotSerialized)
    {
        /* PCIe device notification - disabled until device exists */
    }

    Method (_Q48, 0, NotSerialized)
    {
        /* PCIe device notification - disabled until device exists */
    }

    Method (_Q49, 0, NotSerialized)
    {
        /* PCIe device notification - disabled until device exists */
    }

    /* _Q4B: WMI Event */
    Method (_Q4B, 0, NotSerialized)
    {
        /* WMI notification - disabled until device exists */
    }
}
