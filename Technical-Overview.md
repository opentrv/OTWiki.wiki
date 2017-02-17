## Physical Components
There are 3 main components to OpenTRV - they communicate over wireless RF
* Smart radiator valve actuators - fitted to radiator valve heads, running on batteries
* Boiler controller - listens for valves requesting heat
* Secure stats hub - listens to valves, gathers stats

The boards are powered by [[Amtel AVR ATMEGA|Amtel AVR ATMEGA Boards]] microcontrollers (similar to Arduino) and use [[RFM23B]] radio transcievers for communication.

The boards have sensors for temperature, humidity, light level

## Code
A single C++ [generic code base](https://github.com/opentrv/OpenTRV-Arduino-V0p2/tree/master/Arduino/V0p2_Main) is used across the AVR based boards - [C style macros](https://github.com/opentrv/OpenTRV-Arduino-V0p2/blob/master/Arduino/V0p2_Main/V0p2_Generic_Config.h) are used to tailor the binary to the functions required on the board and to conserve ROM space.