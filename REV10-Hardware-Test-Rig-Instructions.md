This wiki is written for the code in tag: https://github.com/opentrv/OTMakeSupport/tree/20160728-REV10HardwareTestv0.2.1

The code can be found [here](https://github.com/opentrv/OTMakeSupport/tree/20160728-REV10HardwareTestv0.2.1/Hardware_Testing/rev10TestRig/rev10HardwareTest)
# 1. Manifest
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
1. Plug the USB hub into the RPi using the USB-A to B Cable
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/RPi-with-hub.jpg]]
1. Plug the USB-A to micro USB cable into the RPi and the USB hub.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/RPi-with-hub2.jpg]]
1. Plug a micro USB cable into the USB hub.
1. Plug the FTDI cable into the USB hub.
1. Plug the USBTinyISP into the USB hub, using a USB-A to B cable.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/RPi-with-hub3.jpg]]
1. Plug the mouse and keyboard into the USB hub.
1. Plug the HDMI cable for the monitor into the RPi.
1. Ensure that the SD card is correctly inserted in the RPI.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/RPi-sdcard.jpg]]
1. Plug the USB hub into a mains socket, using the cable provided.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/hub-psu.jpg]]
1. Wait for the RPi to boot into a desktop.
1. Open a terminal window by pressing CTRL+ALT+TAB.

# 3. Program the REV10s
## Setup
1. Ensure that the USBTinyISP is plugged in and that the green LED is on.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/isp.jpg]]
1. Ensure that a terminal window is open.

## Usage
1. Ensure the REV10 does not have a SIM900 inserted.
1. Ensure that the pins on the 20 pin header of the REV10 have been clipped as shown.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/rev10-pins.jpg]]
1. Plug the 6-pin IDC header into the REV10. Make sure the red wire on the ribbon cable is on the pin marked VCC.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/rev10-with-isp.jpg]]
1. Plug the micro USB cable attached to the USB hub into the REV10
1. Type './program.sh' into the terminal window and press ENTER. This launches **avrdude**, which does the actual programming.
1. Wait for avrdude to finish.
    - The output below indicates success.
    - See section Avrdude Errors in Troubleshooting for failures.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/avrdude-success.jpg]]
1. Repeat from step X

# 4. Test the REV10s
## Setup
1. Ensure that the FTDI cable is plugged.
1. Ensure that a terminal window is open.
1. Type './rev10HardwareTest.py' into the terminal window and press ENTER.

## Usage
1. Plug the FTDI cable into the 20 pin connector of the REV10.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/rev10-with-ftdi.jpg]]
1. Plug the micro USB cable to the REV10.
1. Wait for the tests to finish. All the tests will be run, even if some fail.
    - The tests should take ~20 seconds to finish.
    - On success, the program will print 'ALL TESTS PASSED' in green.
    - On failure, the program will print 'TESTS FAILED' followed by a list of failed tests, in red.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev7TestRig/testrigphotos/hardware%20test%20output.jpg]]
    - The UILED cannot be tested by the program, but will start blinking once the tests are completed.
    - The boiler relay cannot be tested by the program, but will start clicking and LED1 will start blinking in time with the UILED.

## Tests
| Test | Function | Expected Result |
| --- | :--- | :--- |
| VCC | Checks the supply voltage from the 3.3V regulator. | Should be between 3-3.6 V. |
| Serial | Performs a loop-back test on the hardware UART. | Received buffer should be 'PING' |
| LightSensor | Checks that the light sensor is sane | Should not be 0 or 255. |
| RFM23B| Checks that the RFM23B can be talked to. | Sets RFM23B registers to normal values |
| TMP112 | Checks that the TMP112 returns a sane value | Should be between 15 and 40 C |
| UILED  Flashes LED at the end of the tests. | LED should flash. |
| HeatCall | Will be implemented when board is fixed. | N/A |
| PSU | This is not implemented as it involves mains power. | N/A |
| SIM900 | <Checks that the SIM900 responds to an AT command.> Not implemented | Should respond with an 'AT'. |

# 5. Troubleshooting
- If the RPi fails to start, make sure the SD card is plugged in.

## Avrdude Errors
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/avrdude-fail1.jpg]]
- Avrdude cannot talk to the programmer.
- Make sure the USBTinyISP is plugged in.

[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/avrdude-fail2.jpg]]
- The programmer was found but could not communicate with the REV10.
- Make sure the REV10 is powered correctly.
- Make sure the programming cable is correctly plugged in to the REV10.
- Try unplugging the USB cable from the programmer, and plugging it back in.

[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev10TestRig/rev10HardwareTest/images/avrdude-fail4.jpg]]
- Avrdude failed to verify the program was written correctly.
- Press CTRL+C to cancel programming, check the REV10 is powered and try again. If the error repeats, it is likely that the REV10 is faulty.
