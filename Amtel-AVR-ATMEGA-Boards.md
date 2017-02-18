OpenTRV currently uses Amtel AVR ATMEGA328P microcontrollers

The microcontroller ROM normally contains a bootloader and OpenTRV firmware (similar to an Arduino).  The bootloader allows the OpenTRV firmware to be replaced using a TTL-232R-3V3 serial cable connected to a PC.  Note: It is possible, with the aid of an in-circuit programmer (such as an Arduino Uno) to omit the bootloader from the ROM image and only install the OpenTRV firmware.
