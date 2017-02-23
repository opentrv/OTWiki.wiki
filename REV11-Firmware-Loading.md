# REV11 Config + Flashing Instructions
This wiki is written for the code in the following tags:
- OpenTRV-V0p2 tag: https://github.com/opentrv/OTRadioLink/releases/tag/20160908-REV11SecureCommsv1.1
- OTRadioLink tag: https://github.com/opentrv/OpenTRV-Arduino-V0p2/releases/tag/20160908-REV11SecureCommsv1.1
- OTAESGCM tag: https://github.com/opentrv/OTAESGCM/releases/tag/20160908-REV11SecureCommsv1.1

and was tested using:
- Arduino IDE v1.6.8 with:
    - Arduino AVR Boards v1.6.12
    - OpenTRV-V0p2 v0.0.5

## Manifest
### Hardware
- Computer.
- REV11s.
- 3.3 V FTDI lead.
- FTDI to I2CEXT adaptor.
- PSU/2xAAA batteries for each REV11.

### Software
- Arduino v1.6.8+
    - OpenTRV Boards v0.0.5
    - Arduino AVR Boards v1.6.12+
- Git (optional)

## Setting Up The Toolchain
Note that you must install the latest FTDI VCOM drivers if required (e.g. on Windows or Mac?), or create the appropriate udev rule on Linux. Not included in this document, but easy to find.

### The Arduino IDE
- Install the latest Arduino IDE from arduino.cc/downloads.
- Install the OpenTRV V0p2 Board via the Arduino Boards Manager.
    - Start the Arduino IDE.
    - Open the preferences window from File>Preferences.
    - *OPTIONAL: Enable verbose compilation and firmware upload by checking the 'Show verbose output during:' options.*
    - Copy the following URL into the 'Additional Boards Manager URLs' box:
`https://raw.githubusercontent.com/opentrv/OpenTRV-Config/master/Arduino/package_opentrv_index.json`

    - Open Tools>Boards>Boards Manager. 'OpenTRV V0p2' should be listed at the bottom. If not, close Boards Manager and try opening it again.
    - Click install.
    - Select Tools>Boards>OpenTRV V0p2

### The Source Code And Libraries
The source code can be obtained via Git or by downloading directly from Github.
- Get the OpenTRV-V0p2 source code from the provided tag.
- Get the OTRadioLink and OTAESGCM libraries from the provided tags and install via the library manager.
    - Sketch>Include Library>Add .zip Library...
    - Navigate to the appropriate .zip file and left-click OK. *For OpenTRV libraries, this is the .zip file in the top level of the git repo named after the library, e.g. OTRadioLink.zip.*

## Flashing The Firmware
### Preparation
- Make sure the Arduino IDE is open and set up correctly.
- Open 'V0p2_Main.ino' by File>Open... and finding V0p2_Main.ino from where it was downloaded.
- Plug in the FTDI lead and test it by opening the Arduino Serial Monitor (Click on the icon of a magnifying glass in the top right, or use CTRL+SHIFT+M).
    - If it throws an error, make sure the FTDI cable is correctly set up and that the correct COM port (Windows) or serial device (Linux, Mac?) has been selected in the Tools>Port> menu option.
- Set up the serial monitor: newline, 4800 baud

### Choosing A Config
- Switch to the 'V0p2_Generic_Config.h' tab.
- Uncomment the correct config and *make sure all other configs are commented.*
- *In this case, 1 device must be loaded with CONFIG_REV11_SECURE_STATSHUB and the rest must be CONFIG_REV11_SECURE_SENSOR.*
- Check that it compiles by left-clicking the tick button in the top left corner of the Arduino IDE. The following picture is with verbose compilation enabled:
<pic of successful compilation>

### Flashing The Device
- Plug the FTDI cable into the device, using the appropriate adaptor, and power it up. *This will depend on the specific programming cable you are using!*
- Left-click the 'play' button in the top left corner to compile and upload the firmware to the device.
- Open the serial monitor and it should display the following string:
```
OpenTRV: board V0.2 REV11 2016/Sep/07 10:25:41
```

## Setting Up The Devices
Uploading firmware via the Arduino IDE should not clear the device configuration. The following steps are intended for troubleshooting and should not be needed.

### The Sensors
- Open the serial monitor and wait for the first few transmission attempts.
- If `!Tx err` appears, a key has not been set. See [Key Setting](#key-setting).

### The Statshub
- If Rx err warnings appear, then either no key is set, or it is receiving from unpaired devices with the correct key. See [Key Setting](#key-setting) and [Setting Node Associations](#setting-node-associations).


# Pairing Sensors to a Stats-hub

Note: A general guide to pairing can be found at [[Pairing Devices]].

## Key Setting
- Enter a 16 byte key using the command `K B ` followed by a string of 16 space delimited hexadecimal values, e.g. `K B 00 11 22 33 44 55 66 77 88 99 aa bb cc dd ee ff`
- On success, it will print the key followed by `B set\nOK`
- To clear the key, use `K B *`

## Setting Node Associations
### Getting The Sensor Node ID
- Plug a sensor node into the computer.
- Use the command 'I' to get the node ID as an 8 byte space delimited string.
- Record this somewhere for pairing with the stats-hub

### Node Association
- Plug the stats-hub into the computer.
- Use the command `A ` followed by the 8 byte node ID obtained in 'Getting The Sensor Node ID', e.g. `A 00 11 22 33 44 55 66 77 88`
- In order to check how many/what nodes are associated, use the command 'A ?'
- In order to clear all node associations, use the command 'A \*'. This will delete **ALL** pairings on the stats-hub!.

On failure of any command, the following string will be printed:
```
Invalid, ignored.
OK
```

