# Aim
To isolate the conditions and causes of key and node association loss on REV7s and REV10s running the DORM1-1.0.4-20160315 release of the V0p2_Main firmware.

Specifically, the first time a key or node association is set, it is not retained in the EEPROM.

# Where to find things:
**These are in a temporary development area before they are moved into test and/or distributable content areas. These links may change.**
- [Full report](https://github.com/opentrv/OTRadioLink/blob/master/dev/v0p2_key_amnesia/eeprom_tests.md)
- [Hex files of EEPROM dumps.](https://github.com/opentrv/OTRadioLink/tree/master/dev/v0p2_key_amnesia/EEPROM%20memory%20dumps) These are all in intel hex format, except for a brief description at the start.

# The Problem
The secret key is lost the first time it is written to a device that has been programmed over ISP (e.g. with the USBTinyISP programmer).
To reproduce:
- Program an OpenTRV device with V0p2_Main firmware, using ISP.
- Set a key.
- The key will be lost before or after the first packet to be transmitted (sorry this is vague, I'm working on it)

# Summary of findings:
- The key is definitely written to EEPROM.
- The key is always lost to all FFs.
- Key loss and retention are independent of resetting and power-cycling.
- Long term key retention only seems to require the EEPROM location to be written to and then cleared first.
- No other EEPROM locations currently in use seem to be affected.
- Our underlying key setting and reading functions appear to work as expected (tested on the same REV7 in a minimal program).

**NOTE:** All tests so far have been short term i.e. < 1 hr.

# Future tests:
- Is key retention independent of EEPROM location?
- Is key retention independent time?
    - Powered on?
    - Powered off?
- Is key retention independent of brown out detection voltage?
- Is key retention dependent on EEPROM access to:
    - Location containing key?
    - Other locations?
- Is key retained after a set-clear-set cycle, with no resets? i.e.:
    - K B xx...
    - K B *
    - K B xx...
- Longer key retention tests will be part of our general long term tests.
- Make sure we aren't accidentally erasing the key somewhere else.
- Test a minimal V0p2_Main, turning options on one at a time.
- ~~EEPROM tests without using V0p2 firmware.~~
- ~~Is the length of the key important?~~
- ~~Is the rate at which the key is written important?~~

# Links
Although we have not been able to find any references to our specific problem, there were a couple of interesting articles and discussions on EEPROM corruption.

- [Atmel article on preventing EEPROM corruption.](http://atmel.force.com/support/articles/en_US/FAQ/Prevent-EEPROM-corruption)
- [Thread on avrfreaks.net.](http://www.avrfreaks.net/forum/eeprom-data-corruption-1)
    - http://www.avrfreaks.net/comment/664433#comment-664433
    - http://www.avrfreaks.net/comment/458731#comment-458731
