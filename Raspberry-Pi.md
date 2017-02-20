A Raspberry Pi can be connected to a [[Secure Stats Hub]] to provide advanced functionality.

These boards run the Linux operating system on an Arm processor with a few hundred MB of RAM, HDMI and USB and cost as little as [£4](https://thepihut.com/products/raspberry-pi-zero?variant=14062715972).  WiFi can be added for [£3](http://www.ebay.co.uk/itm/111756157681).

Code for this board can be found in the [OpenTRV-Java](https://github.com/opentrv/OpenTRV-Java) repo.

All Raspberry Pi boards feature
* 100s of MB RAM
* HDMI
* Linux
* USB
* 3.3v RS232 Serial
  * Serial port instructions [[here|RaspberryPi Serial]]

The [£4 Pi Zero](https://thepihut.com/products/raspberry-pi-zero?variant=14062715972) has 512MB RAM.  You will probably want a [£2 micro USB adapter](https://thepihut.com/products/usb-to-microusb-otg-converter-shim) and a [£3 WiFi adapter](http://www.ebay.co.uk/itm/111756157681).

## Raspbian operating system

[Raspbian](https://www.raspberrypi.org/downloads/raspbian/) Linux is the officially supported operating system on Raspberry Pi.  It comes in 2 flavours:

* Raspbian with Pixel
  * This has as a full graphical user interface and will be most familiar to most people.  It comes with most components installed and is over 4GB.
* Raspbian lite
  * This has a command-line interface or ssh and you will usually need to use `sudo apt-get` to install missing components

## Enable SSH
SSH is disabled by default in the latest version of Raspbian.  To enable it, you have a couple of options.

* Use raspi-config
  * `sudo raspi-config`
  * Advanced Options > SSH > Yes
* Create an empty file named `ssh` on the root of the (FAT partition) on the SD card
  * After writing the Raspbian image to an SD card on your PC, create an empty file at the root of the named `ssh`
