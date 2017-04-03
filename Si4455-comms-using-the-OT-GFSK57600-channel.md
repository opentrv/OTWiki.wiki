- These are the tools and settings used to successfully send frames from the ZetaRF module to the RFM23B, using the OT GFSK57600 channel.
- Currently only works one way.

__Note:__
The WDS does not seem to generate the variable packet length config correctly. Using an SDR, it was found that a length byte is not added to after the sync word. In order to get the radios talking to each other, this was added in manually in the tests.

# Tools and Libs
- Using the RF Solutions ZetaRF 868 module.
    - Based on the examples, I believe this uses the B1 revision of the chip (20170403)
- Silicon Labs Wireless Development Suite (WDS) 3.2.11.0, used to generate config.
    - Windows only, did not work in WINE.
    - Hung Windows 10 (entire OS) several times.
    - Being replaced by Simplicity Studio but no support for discrete radios yet (20170403).
    - [Getting Started app note](https://www.silabs.com/documents/public/application-notes/AN796.pdf)
- [ZetaRf](https://github.com/GIPdA/ZetaRF) arduino library.
    - Changing config involves editing library.

# Generating a config with the WDS
## Using WDS
1. Start a new simulation.
1. Choose Si4455.
1. Choose ```Radio Configuration``` application.
1. Enter settings.
    - Want an "Empty Project" (top entry in the project types box).
    - Save/load XML file using buttons along the right hand side of the subwindow.
1. To generate a c header with the config options:
    - Click on the ```Generate source``` button at the bottom right.
    - Select ```Save custom radio configuration header file```.

## Settings
1. Select ```Empty Project```.
2. Choose following settings:

__Frequency and Power__

| Setting | Value | Unit |
| :--- | ---: | :--- |
| Base Frequency | 868.00000 | MHz |
| Channel spacing | 100.00 | KHz |
| Channel number | 5 |  |
| Crystal Frequency | 30.000 | MHz |
| Crystal freq. tuning | 0x52 |  |
| Crystal tolerance RX | 30.0 | ppm |
| Crystal tolerance TX | 30.0 | ppm |
| Use external TCXO/Ref Source | unchecked |  |
| Si4010 as TX | unchecked |  |
| PA power level | 0x4F |  |

__RF Parameters__

| Setting | Value | Unit |
| :--- | ---: | :--- |
| BW source | RX/TX ppm |  |
| Modulation Type | 2GFSK |  |
| Data rate | 57.602 | kbps |
| Deviation | 28.750 | kHz |
| Rx bandwidth | Auto-Calc | kHz |
| RSSI threshold | 0xFF |  |

__Packet__

| Setting | Value | Unit |https://www.ofcom.org.uk/__data/assets/pdf_file/0028/84970/ir_2030-june2014.pdf
| :--- | ---: | :--- |
| Use Manchester encoding | unchecked |  |
| __Packet TX threshold__ | 48 | bytes |
| __Packet RX threshold__ | 48 | bytes |
| Preamble TX length | 8 | bytes |
| Preamble RX threshold | 20 | bits |
| Preamble pattern | Std. 1010 pattern (>=40 bits) |  |
| Sync word length | 2 | bytes |
| Sync word (on air int.) | 2D D4 |  |
| Length | 20 | bytes |
| Enable variable packet length | checked |  |
| Transmit CRC at the end of Payload | unchecked |  |
| Check CRC at the end of Payload | unchecked |  |

- Rest of CRC settings not used and can be ignored.
- Don't know what the __bolded__ entries actually do.

__Interrupts__ Ignored.

| Setting | Value | Unit |
| :--- | ---: | :--- |

__GPIO and FRR__ Ignored.

| Setting | Value | Unit |
| :--- | ---: | :--- |

# ISM bands
- We transmit at 868.5 MHz which is in band 48. See page 21:
https://www.ofcom.org.uk/__data/assets/pdf_file/0028/84970/ir_2030-june2014.pdf