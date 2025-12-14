/* SPDX-License-Identifier: GPL-2.0-only */
/* Lenovo Yoga 710-14IKB Lid Switch ACPI Device */

Device (LID0)
{
    Name (_HID, EisaId ("PNP0C0D"))  /* Lid Device */

    Method (_STA, 0, NotSerialized)
    {
        Return (0x0F)  /* Always present */
    }

    Method (_LID, 0, NotSerialized)  /* Lid Status */
    {
        If (^^PCI0.LPCB.EC0.OKEC)
        {
            /* LIDF: Lid flag - 1 = closed, 0 = open (inverted) */
            If (^^PCI0.LPCB.EC0.LIDF)
            {
                Return (0)  /* Lid closed */
            }
            Else
            {
                Return (1)  /* Lid open */
            }
        }
        Else
        {
            Return (1)  /* Assume open if EC not ready */
        }
    }
}
