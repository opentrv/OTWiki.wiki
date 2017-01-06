# Loading REV8 Firmware Using the Walrus
![The Walrus](img/firmware/walrus-connected-firmware.jpg  "The Walrus")

The Walrus board is an all-in-one interface device to make it easy to flash firmware onto the various OpenTRV boards, and also to burn new bootloaderes onto them if necessary.

First, make sure you have [set up your Arduino environment](Setting-up-Arduino).

## Boiler Controller
![The Walrus](img/firmware/boiler_controller-connected.jpg  "The Boiler Controller")

Putting new firmware onto the boiler controller is relatively easy, because they are not locked away inside a TRV case, and can get power from the Walrus.

### Connecting things up
1. Connect the Boiler Controller to the Walrus using the 14-connector ribbon cable. Make sure that the cable is the correct way around, like in the image of the Walrus at the top, and the Boiler Controller image here.
1. Make sure the power-enable jumper on the left-hand side of the Walrus is closed, joining the two pins. This enables the on-board regulator.
1. Make sure the ISP Enable jumper is open, so *not* joining the two pins.
1. Make sure the I2C Ext Power jumper is joining the two pins on the 3.3V side.
1. Connect the Walrus to your PC with a micro-USB cable.

Once connected to the PC, there should be a green light on the left of the Walrus, a red light near the middle of the Walrus.

### Connecting the Serial Port
Head  over to the Arduino IDE now, and bring up the Serial Monitor. Make sure the board is showing as "OpenTRV V0p2" and the port is whatever your PC has as the USB serial device, for example `/dev/ttyUSB0`, or `COM3`. Once in the serial monitor, make sure the baud-rate is set to `4800`.

If the Boiler Controller already has a firmware on it, the console might show some garbage at the top as the board resets, but should then show a reassuring welcome banner and start spitting out some data:

``` text
OpenTRV: board V0.2 REV8 2016/Dec/30 10:19:52
At CLI > prompt enter ? for help
=F@20CE;T0 0 W255 0 F255 0 W255 0 F255 0;S 6 18 e;{"@":"efb7","H|%":50,"L":0,"B|cV":336}
=F@20CF;T0 1 W255 0 F255 0 W255 0 F255 0;S 6 18 e;{"@":"efb7","occ|%":0,"H|%":49,"L":0}
```

If it doesn't have any firmware on it yet, that's fine too - we'll do that next.

### Uploading the Firmware

Open up the firmware Arduino sketch, you should have got this already in the [Setting up Arduino](Setting-up-Arduino) step. If not, go and check out that page, or grab the source from the [OpenTRV-Arduino-V0p2](https://github.com/opentrv/OpenTRV-Arduino-V0p2.git) repository on GitHub.

That should open in the Arduino IDE with a whole bunch of code files.
![The Firmware Project](img/firmware/arduino_project.png "The Firmware Project")

Find the tab with the config file called "V0p2_Generic_Config.h" on it, and scroll down to where it says `Production configs` which should be on about line 58. Make sure nothing in that section is active, so every line should have a `#` in front of it.
![The Firmware Project](img/firmware/arduino_hub_config-a.png "The Firmware Project")

Now go down a bit further, and find the section called `One-offs and special cases`. Make sure the only item in there that is not commented out is the one for `#define CONFIG_DORM1_BOILER`.
![The Firmware Project](img/firmware/arduino_controller_config.png "The Firmware Project")

That's all the configuration that is required. Click the "Tick" button on the top toolbar of the IDE to make sure the Sketch compiles correctly.
You should see a whole bunch of compiler output, and the last couple of lines should  be something like this (the actual numbers might vary slightly):

> Sketch uses 26026 bytes (80%) of program storage space. Maximum is 32256 bytes.
>
> Global variables use 1343 bytes of dynamic memory.

Now you're ready to upload this firmware to the board. Just click the little right-arrow button on the toolbar. That will compile the sketch again, and then start the avrdude upload progress, which could take a minute or two.
If it's all works as hoped, it should end with:

> avrdude done.  Thank you.

Connect the serial monitor again now, and you should see the banner message again, but with the current dated version.

``` text
OpenTRV: board V0.2 REV8 2016/Dec/30 10:19:52
At CLI > prompt enter ? for help
=F@20CE;T0 0 W255 0 F255 0 W255 0 F255 0;S 6 18 e;{"@":"efb7","H|%":50,"L":0,"B|cV":336}
=F@20CF;T0 1 W255 0 F255 0 W255 0 F255 0;S 6 18 e;{"@":"efb7","occ|%":0,"H|%":49,"L":0}
```

Congratulations, you now have the OpenTRV firmware installed on the Boiler Controller.

## Setting a Unique Identifier

While you're connected to the controller, make sure it has a new unique identifier. Only do this if you haven't already paired it with your Stats Hub, otherwise you'll have to do that again too.

Enter 'command mode' by pressing [Enter], the controller should then start sending periodic `>` symbols, indicating it is waiting for input.

Enter the command `I *`, and the controller should generate a new ID:

``` text
>I *
ID: BB F4 BA AB C5 8C CD E3
=F@20CE;T0 40 W255 0 F255 0 W255 0 F255 0;S 6 18 e;{"@":"bbf4","H|%":50,"L":0,"B|cV":330}

>
``` 

Make a note of that ID, you'll need that in the next step, [Pairing Devices](Pairing-Devices)...
