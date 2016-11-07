# Setting Up Arduino

## The Arduino IDE
The Arduino IDE is the easiest way to upload new firmware to the various OpenTRV devices.

First, download and install the latest Arduino IDE from [Arduino](https://www.arduino.cc/en/Main/Software). At the time of writing, this is 1.6.12, but anything newer than about 1.6.8 should be fine too. The exact way to do that will vary depending on your platform, so follow the instructions on their site.

![The Arduino IDE](img/arduino/ide.png  "The Arduino IDE")

## Teaching Arduino about OpenTRV Hardware
Once you have the IDE installed, it needs to be configured for the OpenTRV hardware. 

To do this open the preferences by going to "*File*" -> "*Preferences*", and then putting the OpenTRV board manager URL into the option for "*Additional Boards Manager URLs*":
https://raw.githubusercontent.com/opentrv/OpenTRV-Config/master/Arduino/package_opentrv_index.json

![Arduino Preferences](img/arduino/arduino_prefs.png  "Arduino Preferences")

Once the board manager has been set, you can download the board configuration by going to "*Tools*" -> "*Board*" -> "*Boards Manager*" and searching for "trv". Install the board that should be found called "OpenTRV V0p2". After that has installed, the OpenTRV board should be available at the bottom of the "*Tools*" -> "*Boards*" list.

![Arduino Preferences](img/arduino/board_manager.png  "Arduino Preferences")

## Teaching Arduino about OpenTRV Firmware

There are a couple of libraries that are needed to work on the OpenTRV firmware, namely "OTRadioLink" and "OTAESGCM", and then of course the firmware itself.

To get the libraries, download the following two zip files:

* [OTRadioLink](https://github.com/opentrv/OTRadioLink/raw/TRV1.5-rv1-gE-20160919/OTRadioLink.zip)  
* [OTAESGCM](https://github.com/opentrv/OTAESGCM/raw/TRV1.5-rv1-gE-20160919/OTAESGCM.zip)

And then in the Arduino IDE, go to "*Sketch*" -> "*Include Library*" -> "*Add .ZIP Library...*" and select the OTRadioLink.zip file you just downloaded. Repeat that for the OTAESGCM.zip.

Finally, from a terminal window (or using your favourite Git client) get the matching firmware:

``` bash
git clone https://github.com/opentrv/OpenTRV-Arduino-V0p2.git
cd OpenTRV-Arduino-V0p2
git checkout tags/TRV1.5-rv1-gE-20160919
```


The main Arduino Sketch in there that you can open in the IDE can be found in the folder *Arduino/V0p2_Main/* and is alled "V0p2_Main.ino".