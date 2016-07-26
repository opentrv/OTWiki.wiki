This wiki is written for the code in tag: **MAKE TAG!!!**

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
<photo>
1. Plug the USB-A to micro USB cable into the RPi and the USB hub.
<photo>
1. Plug a micro USB cable into the USB hub.
1. Plug the FTDI cable into the USB hub.
1. Plug the USBTinyISP into the USB hub, using a USB-A to B cable.
<photo>
1. Plug the mouse and keyboard into the USB hub.
1. Plug the HDMI cable for the monitor into the RPi.
1. Ensure that the SD card is correctly inserted in the RPI.
<photo>
1. Plug the USB hub into a mains socket, using the cable provided.
<photo>
1. Wait for the RPi to boot into a desktop.
1. Open a terminal window by pressing CTRL+ALT+TAB.

# 3. Program the REV10s
## Setup
1. Ensure that the USBTinyISP is plugged in and that the green LED is on.
<photo>
1. Ensure that a terminal window is open.

## Usage
1. Ensure that the pins on the 20 pin header of the REV10 have been clipped as shown.
<photo>
1. Plug the 6-pin IDC header into the REV10.
<photo>
1. Plug the micro USB cable attached to the USB hub into the REV10
1. Type './program.sh' into the terminal window and press ENTER.
1. Wait for avrdude to finish.
1. Repeat from step X

# 4. Test the REV10s
## Setup
1. Ensure that the FTDI cable is plugged.
1. Ensure that a terminal window is open.
1. Type './rev10HardwareTest.py' into the terminal window and press ENTER.

## Usage
1. Plug a SIM900 into the REV10.
<photo>
1. Plug the FTDI cable into the 20 pin connector of the REV10.
<photo>
1. Plug the micro USB cable to the REV10.
1. Wait for the tests to finish. All the tests will be run, even if some fail.
    - The tests should take ~20 seconds to finish.
    - On success, the program will print 'ALL TESTS PASSED' in green.
    - On failure, the program will print 'TESTS FAILED' followed by a list of failed tests, in red.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev7TestRig/testrigphotos/hardware%20test%20output.jpg]]
    - The UILED cannot be tested by the program, but will start blinking once the tests are completed.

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
