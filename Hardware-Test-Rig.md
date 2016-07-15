# REV7 Hardware Test Rig Instructions
This wiki is written for the code in tag: https://github.com/opentrv/OTMakeSupport/tree/20160715-REV7HardwareTest0.1.1

## 0. Manifest

TODO

1) Equipment / rig supplied.
2) Equipment / skills / knowledge that tester should already have.

## 1. Setup the Raspberry Pi for WIFI access.
### Initial Setup
1. Connect a monitor and a mouse and keyboard to the Raspberry Pi (RPi).
2. Connect power.
3. Connect to your wifi network.
4. Open a terminal and type 'sudo ifconfig' to get the RPi's ip address. Note this down.

### Normal Use
1. Log in using Putty.
    - Username: pi
    - Password: raspberry
    - Host: 192.168.xxx (RPi's ip address)
2. Powering down
    - Type 'sudo shutdown now' to power the RPi down.
    - IMPORTANT!!! Wait for the green LED on the RPi to stop flashing before removing power! Otherwise, it might corrupt the SD card.

For more detailed instructions on SSH with the RPi:
https://learn.adafruit.com/adafruits-raspberry-pi-lesson-6-using-ssh/overview

## 2. Program the REV7s
### Setup
1. Plug the ISP into the Pi and the adaptor board.
2. Plug the power connections into the Pi and the adaptor board.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev7TestRig/testrigphotos/adaptor_programming.jpg|alt=Adaptor board with ISP and power connections]]
3. Plug the 14 way ribbon cable into the adaptor board.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev7TestRig/testrigphotos/adaptor_programming2.jpg|alt=Adaptor Board with I2CEXT]]

### Usage
1. Plug the 14 pin cable into the I2CEXT connector on the REV7.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev7TestRig/testrigphotos/rev7_programming.jpg|alt=REV7 with ribbon cable]]
2. Open an terminal on the Pi and run './program(.sh?)'
3. Once the program exits, remove the cable.

## 3. Test the REV7s
### Setup
1. Make sure the ISP is not connected to the adaptor board.
2. Plug the FTDI cable into the Pi and the adaptor board.
3. Plug the power connections into the Pi and the adaptor board.
4. Plug the motor test cables into the adaptor board.
5. Plug the 14 way ribbon cable into the adaptor board.
[[https://github.com/opentrv/OTMakeSupport/blob/master/Hardware_Testing/rev7TestRig/testrigphotos/adaptor_testing.jpg]]

### Usage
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

### Tests
- Serial:         Loop back test on serial.
- Vcc:            Checks the measured supply voltage is within tolerance.
- Xtal:           Compares the crystal to the internal resonator.
- LightSensor:    Checks the output from the phototransistor is not 0 or 255.
- SHT21:          Checks the SHT21 is giving a sane temperature value (15 < T < 40)
- RFM23B:         Checks the RFM23B can be talked to over SPI.
- Buttons:        Checks the button is not stuck on.
- Potentiometer:  Checks the pot is not at either end.
- MotorLeft:      Checks the H-Bridge will run when the ML pin is pulled low.
- MotorRight:     Checks the H-Bridge will run when the MR pin is pulled low.
- UILED:          Flashes the onboard LED

## RPi Connections:

[[http://elinux.org/images/3/30/B_plus_hdr_sm.jpg|alt=Raspberry Pi GPIO]]

```
  3V3 - 1 2 - X
 Blue - 3 4 - X
Green - 5 6 - Brown
```