# Installing a Bootloader
![The Walrus](img/firmware/walrus-connected.jpg  "The Walrus")

To install a bootloader onto a device, you will need:

* An ISP, which is a programmer. You can either buy a little USB programmer, or if you are familiar with Ardiuno, you can use the (somewhat more fiddly) [Arduino as an ISP](https://www.arduino.cc/en/Tutorial/ArduinoISP) method.
* A Walrus board, to interface between the programmer and the OpenTRV devices.
* avrdude, used to upload ROM and EEPROM data to the microcontrollers.
* A copy of the bootloader hex file.


## Connecting things up
The exact process can vary a bit, depending on the target device...
TODO: Add different instructions if powering the device not from USB?

### Secure Stats Hub
![The Secure Stats Hub](img/firmware/secure_stats_hub-connected.jpg  "The Secure Stats Hub")

1. Remove any batteries from the Secure Stats Hub board.
1. Connect the Secure Stats Hub to the Walrus using the 14-connector ribbon cable. Make sure that the cable is the correct way around, like in the image of the Walrus at the top, and the Stats Hub image here.
1. Connect the small two-connector wires to JP1, which provide power to the stats hub from the Walrus. Again, observe the polarity - here yellow is VCC and green is GND.
1. Make sure the power-enable jumper on the left-hand side of the Walrus is closed, joining the two pins. This enables the on-board regulator.
1. Make sure the ISP Enable jumper is closed, so *is* joining the two pins.
1. Make sure the I2C Ext Power jumper is joining the two pins on the 3.3V side.
1. Connect the Walrus to your ISP with a small ribbon cable.
1. Connect the Walrus to the your PC with a USB cable (for power to the boards)
1. Connect the ISP to your PC with a USB cable.


### Boiler Controller
TODO: same picture as for the Stats Hub, but without the yellow and green wires)

1. Connect the Boiler Controller to the Walrus using the 14-connector ribbon cable. Make sure that the cable is the correct way around, like in the image of the Walrus at the top, and the Boiler Controller image here.
1. Make sure the power-enable jumper on the left-hand side of the Walrus is closed, joining the two pins. This enables the on-board regulator.
1. Make sure the ISP Enable jumper is closed, so *is* joining the two pins.
1. Make sure the I2C Ext Power jumper is joining the two pins on the 3.3V side.
1. Connect the Walrus to your ISP with a small ribbon cable.
1. Connect the Walrus to the your PC with a USB cable (for power to the boards)
1. Connect the ISP to your PC with a USB cable.

## Uploading the Bootloader

The exact steps here may vary slightly depending on the ISP you are using. These are the steps if you are using one of the USB programmers.

1. Start the Arduino IDE
1. Make sure "Tools" > "Board" is set to "OpenTRV V0p2"
1. From the "Tools" menu, change the "Programmer" setting near the bottom to match your ISP, in this case "USBtinyISP"
1. Click "Tools" > "Burn Bootloader"

There should be some output in the bottom of the IDE, finishing with 

    avrdude done.  Thank you.

You are now bootloaded, and ready to [Install some firmware](REV8-Firmware-Loading-Walrus)... 

## Misc
### OpenTRV Fuse Settings

See [OpenTRV-Config](https://github.com/opentrv/OpenTRV-Config/blob/master/Arduino/OpenTRV_0.0.5/boards.txt) for full list of Arduino board settings and [Arduino IDE 3rd party Hardware Spec](https://github.com/arduino/Arduino/wiki/Arduino-IDE-1.5-3rd-party-Hardware-specification#boardstxt) for a description of how it works.
```
opentrv_v0p2.bootloader.low_fuses=0x42
opentrv_v0p2.bootloader.high_fuses=0xde
opentrv_v0p2.bootloader.extended_fuses=0x06
opentrv_v0p2.bootloader.unlock_bits=0x3F
opentrv_v0p2.bootloader.lock_bits=0x2F
```

Alternatively, there is a script [here](https://github.com/opentrv/OTMakeSupport/blob/master/Programming%20Scripts/fuse-bootl.sh) for flashing over the command line (requires Mac/Linux and some editing of paths), which uses the following settings: 
```
Ulock:w:0x3F:m -Uefuse:w:0x06:m -Uhfuse:w:0xde:m -Ulfuse:w:0x42:m 
```

