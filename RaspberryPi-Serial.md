# Connecting a RaspberryPi

The Walrus is a great board if you're working with a bunch of OpenTRV devices, and burning bootloaders, as it can easily switch into ISP mode, and provide power to the target boards, but as the RasberryPi comes with a UART all ready to go, it seemed like it would be nice to just use that to talk directly to the Stats Hub...

## Setting up the Pi

The first challenge is that the RaspberryPi comes set up in such a way that the UART is already being used to output the console output, so trying to use it for anything else will just not work.

The first step therefore is to turn off the default console output on this serial port. Instructions will vary depending on which model of Raspberry Pi you are using.  Search around for "disabling serial console".

### Raspberry Pi 3

1. Edit `/boot/config.txt` and make sure that `enable_uart` is set to `1`. If it is zero, it is disabled.
1. Edit `/boot/cmdline.txt` and remove any `console` options that reference `serial`. For example, my config for Raspbian Jessie had this in it, which I removed: `console=serial0,115200`
1. Reboot.

The serial port should now be available for use just like any other serial port, under `/dev/serial0`.

### Raspberry Pi Zero

1. Edit `/boot/cmdline.txt` and remove any `console` options that reference `serial`. For example, my config for Raspbian Jessie had this in it, which I removed: `console=serial0,115200`
1. Reboot.

The serial port should now be available for use just like any other serial port, under `/dev/serial0`.


## Wiring up to the Secure Stats Hub
![Secure Stats Hub](img/hardware/stats_hub_serial.png)

The RX and TX pins are on the I2C_EXT connector on the Stats Hub. It's worth noting that the VCC pin on that header is not connected, so you'll need to use the one on the ATMega header instead. You shoudld not put batteries in the hub, because we'll be getting power from the RaspberryPi.

![RaspberryPi Serial](img/hardware/raspberrypi-serial.png)
(image courtesy of [pinout.xyz](https://pinout.xyz/pinout/uart))

The RaspberryPi has the serial pins on the GPIO header on pins 8 and 10, and conveniently there is also a 3.3v supply on pin 1.

You'll want to make a convenient cable to connect:

* the Pi's 3.3v and GND to the Hub's VCC and GND
* the Pi's BCM 14 (TXD) to the Hub's TX
* the Pi's BCM 15 (RXD) to the Hub's RX

Now you're ready to turn off the RaspberryPi and connect it all up!

![RaspberryPi Serial](img/hardware/raspberrypi_serial.jpg)

## Testing it Out

You should now be able to talk to the serial port on `/dev/serial0` at 4800 baud in any way you like. Such as using the `screen` commmand, putty, or a script of your choosing.

### Screen

`sudo screen /dev/serial0 4800`

### Putty

Simply start putty and connect to `/dev/serial0`, making sure to set the speed to 4800 baud.

### Python

test_serial.py:

    #!/usr/bin/env python
    
    import time
    import serial
    
    ser = serial.Serial(
        port = "/dev/serial0",
        baudrate = 4800,
        parity = serial.PARITY_NONE,
        stopbits = serial.STOPBITS_ONE,
        bytesize = serial.EIGHTBITS,
        timeout = 10
    )
    
    while 1:
        x = ser.readline()
        print x
    
Then run it:

    sudo python ./test_serial.py

See [[Troubleshooting]] if you have problems.

### Go

test_serial.go:

	package main

	import (
	        "fmt"
	        "bufio"
	        "github.com/tarm/serial"
	)
	
	func main() {
	        c := &serial.Config{Name: "/dev/serial0", Baud: 4800}
	        s, err := serial.OpenPort(c)
	        if err != nil {
	                fmt.Println(err)
	        }
	
	        reader := bufio.NewReader(s)
	        for {
	                reply, err := reader.ReadBytes('\x0a')
	                if err != nil {
	                    panic(err)
	                }
	                fmt.Println(string(reply))
	        }
	}

Then build and run it:

    go get github.com/tarm/serial
    go build test_serial.go
    sudo ./test_serial

Should produce some output, depending on what you have registered with the Hub:

	pi@rasbperry:@~ $ sudo ./read
	@":"8C{"@":"C1F8BED8A9AAB8C5","+":0,"T|C16":309,"H|%":60,"O":1}
	
	{"@":"C1F8BED8A9AAB8C5","+":1,"vac|h":0,"B|cV":201,"L":155}
	
	{"@":"C1F8BED8A9AAB8C5","+":2,"v|%":0,"tT|C":14,"tS|C":0}
	
	{"@":"C1F8BED8A9AAB8C5","+":3,"vC|%":0,"gE":0,"T|C16":309}
	
	{"@":"99A9AAB0D5968399","vac|h":0,"L":0,"T|C16":313}
	
	{"@":"C1F8BED8A9AAB8C5","+":7,"T|C16":310,"H|%":60,"O":1}


If you have any questions or comments, head over to [the forum thread all about it](https://forum.myradbot.com/t/accessing-the-stats-hub-data-without-a-walrus-using-a-raspberrypi/46).