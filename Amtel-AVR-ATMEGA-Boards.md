OpenTRV currently uses Amtel AVR ATMEGA328P microcontrollers - this generation of boards are known as V0p2 (v0.2).

The microcontroller ROM normally contains a bootloader and OpenTRV firmware (similar to an Arduino).  The bootloader allows the OpenTRV firmware to be replaced using a TTL-232R-3V3 serial cable connected to a PC.  

Note: It is possible, with the aid of an in-circuit serial programmer (ICSP), such as an Arduino Uno, to omit the bootloader from the ROM image and only install the OpenTRV firmware.  This is less desirable as ICSP pins are used for other purposes on the boards - the result is that power can flow "backwards" through the programmer or the board.  This has not been fully analysed, though no damage has yet been observed.
