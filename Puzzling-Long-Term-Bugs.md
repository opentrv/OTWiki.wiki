A list of bugs that we'd like help solving.

- Some REV7 and other V0p2 units seem to have problems with serial RX and TX, garbling some characters
    - Seems especially problematic for longer (16+?) blocks of characters such as setting a key
    - Have tried to ensure no sleeping or other fiddling with CPU clock during UART operation
    - Seems to apply to a few % of REV7, REV10 boards at least
    - It has been possible to load a large (30KB) app over serial with the bootloader.
    - The internal oscillator is factory calibrated to within 10% (p304, table 29-9).
    - For 8 bit UART the max error the receiver can tolerate is about 4.5% (p185, table 20-2).
    - Source for the above (20160929): [AVR328P datasheet (2015-11)](http://www.atmel.com/images/Atmel-8271-8-bit-AVR-Microcontroller-ATmega48A-48PA-88A-88PA-168A-168PA-328-328P_datasheet_Complete.pdf)
    - App note on calibrating the internal oscillator: [AVR053](http://www.atmel.com/Images/Atmel-2555-Internal-RC-Oscillator-Calibration-for-tinyAVR-and-megaAVR-Devices_ApplicationNote_AVR053.pdf)
    - See https://opentrv.atlassian.net/browse/TODO-984
- ~~SIM900 cannot restart PDP context if it loses signal while connected to GPRS.~~
    - The SIM900 enters an undocumented state with the same name as the 'PDP-DEACT' state, but cannot start GPRS from it.
    - As far as I can tell, this is undocumented and there is no way out.
    - Current workaround is to reset the SIM900.
- ~~REV10 occasionally stops sending GSM packets, although the firmware is working correctly and the SIM900 responds as if it is sending.~~
    - This is a SIM900 bug. Workaround by reseting SIM900 every 255 messages.
- ~~Failure to program ATMega328p EEPROM on long (>8 bytes?) writes.~~
    - Solved. Details can be found [here](https://github.com/opentrv/OTWiki/wiki/Key-Amnesia-Investigation)