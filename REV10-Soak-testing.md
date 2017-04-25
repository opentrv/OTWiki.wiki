- OpenTRV-Arduino-V0p2 tag [20170421-REV10SoakTesting](https://github.com/opentrv/OpenTRV-Arduino-V0p2/releases/tag/20170421-REV10SoakTesting)
- OTRadioLink tag [20170421-REV10SoakTesting](https://github.com/opentrv/OTRadioLink/releases/tag/20170421-REV10SoakTesting).
- OTAESGCM tag [20170421-REV10SoakTesting](https://github.com/opentrv/OTAESGCM/releases/tag/20170421-REV10SoakTesting)

# Configuration
- REV10 Config: REV10_SECURE_BHR
- REV7 Config: REV7_AS_SECURE_SENSOR + #define ENABLE_FREQUENT_STATS_TX

| Serial No | Sensor ID |
| --- | --- |
| 7015 | A8 C1 91 AB A2 D7 C3 F4 |
| T01 | BF E4 E1 AB D4 ED FD B6 |
| 7021 | B3 C5 80 87 8E BD AA CE |
| 7065 | C2 AA A6 A7 95 86 CF A6 |
| 7034 | 9D A1 A3 C4 A7 80 A2 C7 |
| 7177 | 9F D0 EC DA 9A C4 F1 8B |
| 7123 | E5 FA 93 96 93 B0 89 C1 |
| 7307 | 93 EB F8 85 F2 AD CE A6 |

# Experiments
| Serial No | Hub ID | role | Start Time | Death Time |
| --- | --- | --- | --- | --- |
| 10080 | C5 97 D0 A9 98 CC BD C0 | BHR no nodes | 20170421-14:29 |  |
| 10081 | F7 97 F8 CB 89 FB 9D 96 | BHR 8 nodes | 20170421-14:29 | 20170424-02:30 |
| 10081 | F7 97 F8 CB 89 FB 9D 96 | BHR 8 nodes + 128 byte !SH | 20170424-12:12 |  |

# Experiments
## Node 10080, 20170421
- Purpose:
    - Stress test to check if relaying affects chances of hanging.
    - No nodes attached.
    - Compare with 10081.

## Node 10081, 20170421
- Purpose:
    - Stress test to check if relaying affects chances of hanging.
    - 8 nodes attached, each transmitting once per minute.
    - Compare with 10080.
- Fails in log file ```udplog_24-04-2017.log``` at 02:30.
- No activity on serial.
- LED off.
- SIM900 LEDs indicating connected to network.
- On reset, following output:
```
OpenTRV: board V0.2 REV10 2017/Apr/20 13:49:10
{"@":"F797F8CB89FB9D96","T|C16":359,"b":0}
{"@":"F797F8CB89FB9D96","T|C16":359,"b":0}
?RX auth B3 C5  // No longer recognising associated nodes
?RX auth C2 AA
?RX auth 9D A1
?RX auth 93 EB
!SH  // Stack overflow!
!SH
!SH
!SH
!SH
!SH
!SH
!SH
?RX auth 9F D0
!SH
!SH
!SH
!SH
!SH

>
!SH

>A ?
IDs:
A8 FF ... F4  // Node associations all have second byte overwritten with 'FF'
BF FF ... B6
B3 FF ... CE
C2 FF ... A6
9D FF ... C7
9F FF ... 8B
E5 FF ... C1
93 FF ... A6
OK
!SH
```

- [EEPROM dump](https://github.com/opentrv/OpenTRV-docs/blob/master/docs/testlogs/REV10SoakTest/eeprom_10081-20170424.hex)
    - Only second byte of node associations seem to be overwritten (don't know about other entries).
    - Key is fine.


## Node 10081, 20170424
- Purpose:
    - Stress test to check if relaying affects chances of hanging.
    - Additionally, stack check triggers at 128 bytes.
    - 8 nodes attached, each transmitting once per minute.
- 
- Occasionally, valves fail to auth  and then succeed again later.
```
OpenTRV: board V0.2 REV10 2017/Apr/24 13:11:18
{"@":"F797F8CB89FB9D96","T|C16":385,"b":0}
{"@":"F797F8CB89FB9D96","T|C16":385,"b":0}
?RX auth E5 FA  // Both E5FA and B3C5 fail to auth.
?RX auth B3 C5
?RX auth C5 97  // Ignore this one
{"@":"F797F8CB89FB9D96","T|C16":386,"b":0}
?RX auth B3 C5  // E5FA starts authing again, B3C5 fails this cycle and starts working again later.
?RX auth C5 97
{"@":"F797F8CB89FB9D96","T|C16":391,"b":0}
?RX auth C5 97
!SH
!SH
!SH
!SH
!SH
!SH
!SH
!SH
!SH
!SH
!SH
?RX auth A8 C1  // fail reported but I think the packet comes through to the server (might be another TX)
!SH
!SH
```
# Stack Overflow Investigation
- Moved to REV10SoakTesting Branch
- Added position reporting to MemoryCheck
    - You assign a number to each recordIfMinSP.
    - That number + stack usage at that point is printed each loop.
    - From this, all !SH's observed (triggered at > 128 bytes left) happen in RFM23BLink._dolisten().
- Added some stack tracing to MemoryCheck to find out what high risk functions are active.
    - works by incrementing and decrementing a variable when entering and exiting fn then printing each loop.
    - Max stack usage observed when following both on called at the same time:
        - RFM23BLink::handleSimpleInterrupt() and decodeMessageRawRxed()
        - RFM23BLink::handleSimpleInterrupt() and bareStatsTX()
    - Some examples of stack usage when above functions are called (going by my stack reporting, worst observed):
        - basic stack: 755
        - basic + decodeMessageRawRxed(): 469
        - basic + bareStatsTX(): 285
        - basic + RFM23BLink::handleSimpleInterrupt(): 635
        - basic + RFM23BLink::handleSimpleInterrupt() + decodeMessageRawRxed(): 41
        - basic + RFM23BLink::handleSimpleInterrupt() + bareStatsTX(): 168
    - Estimated stack usage of above functions (including callers etc.):
        - decodeMessageRawRXed(): ```755 - 469 = 286```
        - bareStatsTX(): ```755 - 285 = 470```
        - handleSimpleInterrupt(): ```755 - 635 = 120```

# Other Notes
- DHD suggests nested interrupts. According to AVR-GCC interrupts docs, they are not usually allowed and have to be enabled explicitly.
    - from http://www.nongnu.org/avr-libc/user-manual/group__avr__interrupts.html
    - "**The AVR hardware clears the global interrupt flag in SREG before entering an interrupt vector. Thus, normally interrupts will remain disabled inside the handler until the handler exits**, where the RETI instruction (that is emitted by the compiler as part of the normal function epilogue for an interrupt handler) will eventually re-enable further interrupts. For that reason, interrupt handlers normally do not nest."
    - Searched Arduino source for anything that may renable interrupts in an interrupt. Couldn't find anything in places we are using.
        - ISR(xxx, NO_BLOCK)
        - sei()
        - interrupts()
