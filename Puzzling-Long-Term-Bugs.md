A list of bugs that we'd like help solving.

- Some REV7 and other V0p2 units seem to have problems with serial RX and TX, garbling some characters
    - Seems especially problematic for longer (16+?) blocks of characters such as setting a key
    - Have tried to ensure no sleeping or other fiddling with CPU clock during UART operation
    - Seems to apply to a few % of REV7, REV10 boards at least
    - It has been possible to load a large (30KB) app over serial with the bootloader.
- ~~Failure to program ATMega328p EEPROM on long (>8 bytes?) writes.~~
    - Solved. Details can be found [here](https://github.com/opentrv/OTWiki/wiki/Key-Amnesia-Investigation)
- SIM900 cannot restart PDP context if it loses signal while connected to GPRS.
    - The SIM900 enters an undocumented state with the same name as the 'PDP-DEACT' state, but cannot start GPRS from it.
    - As far as I can tell, this is undocumented and there is no way out.
    - Current workaround is to reset the SIM900.
- REV10 occasionally stops sending GSM packets, although the firmware is working correctly and the SIM900 responds as if it is sending.
    - I assume this is a SIM900 bug.
    - Currently testing a workaround: Reset SIM900 every 255 messages.