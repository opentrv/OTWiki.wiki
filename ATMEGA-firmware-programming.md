The microcontroller FLASH normally contains a bootloader and OpenTRV firmware (similar to an Arduino).  The bootloader allows the OpenTRV firmware to be updated with a serial cable.

# Connecting
There are 3 main ways to connect to a ATMEGA micro-controller to program it
* USB serial cable TTL-232R-3V3 (easiest)
* OpenTRV Walrus [[ICSP|Glossary]] (in-circuit serial programmer) board (most versatile)
  * See [[REV11 Firmware Loading Walrus]]
  * See [[REV8 Firmware Loading Walrus]]
* Arduino as an [[ICSP|Glossary]] YMMV

The off-the-shelf USB [TTL-232R-3V3](http://uk.rs-online.com/web/p/interface-development-kits/0429307/) cable can program the [[OpenTRV firmware]] but not the bootloader firmware.  This is normally adequate as boards should come pre-loaded with a bootloader.

The Walrus board is an ICSP that is capable of safely programming the bootloader or the [[OpenTRV firmware]].  It deals with the problem of powering the board during programming without power leaking though circuits that is should not.

And Arduino (e.g. [[Arduino Uno]]) can also be used as an [[ICSP|Glossary]] to program the [[OpenTRV firmware]] or a bootloader.  There are a couple of caveats with this technique:

* AFAIK, If programming the [[OpenTRV firmware]], it replaces the bootloader, which prevents serial cable programming of the board.  The Arduino can also re-program the bootloader so a serial cable can be used again.
* ICSP pins are used for other purposes on the boards - the result is that power can flow "backwards" through the programmer or the board.  It's preferable to use a [[Walrus board]].