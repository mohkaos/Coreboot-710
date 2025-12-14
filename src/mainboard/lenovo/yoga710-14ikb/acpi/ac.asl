/* SPDX-License-Identifier: GPL-2.0-only */
/* Lenovo Yoga 710-14IKB AC Adapter ACPI Device */

Device (ACAD)
{
    Name (_HID, "ACPI0003")  /* Power Source Device */
    Name (_UID, 0)
    Name (_PCL, Package () { _SB })  /* Power Consumer List */

    Method (_STA, 0, NotSerialized)
    {
        Return (0x0F)  /* Always present */
    }

    Method (_PSR, 0, NotSerialized)  /* Power Source */
    {
        If (^^PCI0.LPCB.EC0.OKEC)
        {
            Return (^^PCI0.LPCB.EC0.ADPT)  /* Return AC adapter status */
        }
        Else
        {
            Return (0)  /* Assume on battery if EC not ready */
        }
    }
}
