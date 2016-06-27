A list of bugs that we'd like help solving.

- Failure to program ATMega328p EEPROM on long (>8 bytes?) writes.
    - Long writes to the EEPROM do not always persist ~~on reset~~ (2 devices have lost keys without reset).
    - Rewriting after a reset seems to help.
    - A suggested fix can be found in [TODO-874](https://opentrv.atlassian.net/browse/TODO-874)
    - More comments on [TODO-907](https://opentrv.atlassian.net/browse/TODO-907)
    - An initial write up of an ongoing investigation to isolate the problem can be found [here](https://github.com/opentrv/OTWiki/wiki/Key-Amnesia-Investigation)
- SIM900 cannot restart PDP context if it loses signal while connected to GPRS.
    - The SIM900 enters an undocumented state with the same name as the 'PDP-DEACT' state, but cannot start GPRS from it.
    - As far as I can tell, this is undocumented and there is no way out.
    - Current workaround is to reset the SIM900.