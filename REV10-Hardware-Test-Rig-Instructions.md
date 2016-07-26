This wiki is written for the code in tag: **MAKE TAG!!!**

# 1. Manifest

1) Equipment / rig supplied.
2) Equipment / skills / knowledge that tester should already have.
## Equipment Supplied
- 1x Raspberry Pi w/ SD Card.
- 1x Powered USB hub.
- 1x USBTinyISP w/ USB cable.
- 2x FTDI cable.
- 2x 5 V Micro USB cables.
- 2x 'golden' REV10 boards.

## Other Equipment Required
- 1x Mains Plug
- HDMI Monitor.
- Keyboard and mouse.

# 2. Setup the Raspberry Pi
1. 

# 3. Program the REV10s
## Setup
1. 

## Usage
1. 

# 4. Test the REV10s
## Setup
1. 

## Usage
1. Open an terminal on the Pi and run './test.py'
2. Make sure the potentiometer is central, lighting conditions are not too bright or too dark and that non of the buttons are pressed.
3. Plug the H-Bridge cables into the REV7 H-Bridge connectors (See photo).
    - MAKE SURE YOU DO THIS BEFORE PLUGGING IN THE I2CEXT!
    - The polarity is not important.
4. Plug the 14 pin cable into the I2CEXT connector on the REV7.
5. Wait for the tests to finish. All the tests will be run, even if some fail.
    - On success, the program will print 'ALL TESTS PASSED' in green.
    - On failure, the program will print 'TESTS FAILED' followed by a list of failed tests, in red.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev7TestRig/testrigphotos/hardware%20test%20output.jpg]]
    - The LED cannot be tested by the program, but will start blinking once the tests are completed.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev7TestRig/testrigphotos/rev7_testing.jpg]]

## Tests
| Test | Function | Expected Result |
| --- | :--- | :--- |
| VCC | Checks the supply voltage from the 3.3V regulator. | Should be between 3-3.6 V. |
| Serial | Performs a loop-back test on the hardware UART. | Received buffer should be 'PING' |
| LightSensor | Checks that the light sensor is sane | Should not be 0 or 255. |
| RFM23B| Checks that the RFM23B can be talked to. | Sets RFM23B registers to normal values |
| TMP112 | Checks that the TMP112 returns a sane value | Should be between 15 and 40 C |
| SIM900 | Checks that the SIM900 responds to an AT command. | Should respond with an 'AT'. |
| UILED | Flashes LED at the end of the tests. | LED should flash. |
| HeatCall | Will be implemented when board is fixed. | N/A |
| PSU | This is not implemented as it involves mains power. | N/A |
