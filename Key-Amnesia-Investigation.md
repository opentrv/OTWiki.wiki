This has been fixed in tag https://github.com/opentrv/OTRadioLink/tree/20160701-KeyLossFixed

# Aim
To isolate the conditions and causes of key and node association loss on REV7s and REV10s running the DORM1-1.0.4-20160315 release of the V0p2_Main firmware.

Specifically, the first time a key or node association is set, it is not retained in the EEPROM.

This is linked to [TODO-907](https://opentrv.atlassian.net/browse/TODO-907)

# Where to find things:
**These are in a temporary development area before they are moved into test and/or distributable content areas. These links may change.**
- [Key loss reproduction investigation](https://github.com/opentrv/OTRadioLink/tree/master/dev/v0p2_key_amnesia/1_key_loss_reproduction)
- [Cause of key loss](https://github.com/opentrv/OTRadioLink/tree/master/dev/v0p2_key_amnesia/2_key_loss_isolation)

# The Problem
The secret key is lost the first time it is written to a device that has been programmed over ISP (e.g. with the USBTinyISP programmer).
To reproduce:
- Program an OpenTRV device with V0p2_Main firmware, using ISP.
- Set a key.
- The key will be lost after the first packet to be transmitted.

# Summary of findings
The key loss was caused due to the Tx message counter being improperly initialised.

See [Cause of key loss](https://github.com/opentrv/OTRadioLink/tree/master/dev/v0p2_key_amnesia/2_key_loss_isolation) for more details.

# Further Work
- ~~Find out if decoding secure frames can cause this behaviour.~~
- Make a fix and test to make sure this is the only cause.

# Links
Although we have not been able to find any references to our specific problem, there were a couple of interesting articles and discussions on EEPROM corruption.

- [Atmel article on preventing EEPROM corruption.](http://atmel.force.com/support/articles/en_US/FAQ/Prevent-EEPROM-corruption)
- [Thread on avrfreaks.net.](http://www.avrfreaks.net/forum/eeprom-data-corruption-1)
    - http://www.avrfreaks.net/comment/664433#comment-664433
    - http://www.avrfreaks.net/comment/458731#comment-458731
