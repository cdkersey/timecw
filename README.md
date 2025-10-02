# timecw
Dad's 1990s-vintage DOS morse code clock program. Originally created for
Microsoft Macro Assembler 6.0.

I'll put together some more extensive notes later, but this is known to
assemble to a .com file and run correctly. Every half-hour on the :30 and :00
the time is announced repeatedly for the entire minute. Pressing the spacebar
also causes the time to be announced.

This relies heavily on DOS and BIOS routines for access to clock, display, and
timer features, with the exception of the PC speaker, which is accessed
directly since there are no DOS or BIOS routines for sound. Lines 282-275 set
the frequency of the tone subsequent accesses to port 0x61 start and end the
beep.
