The REV8 board is a type of [[Boiler Controller]].  It varies from the [[REV10]] in that it requires an external power supply

# PCB 

![Boiler Controller](img/hardware/boiler_controller-annotated.png)
![Boiler Controller](img/hardware/boiler_controller-annotated-back.png)

## Pinouts

### J1
1. SPI_MSIO
2. VCC - 3.3v
3. SPI_SCLK
4. SPI_MOSI
5. RESET
6. GND
7. BOILER
8. 
9. SCL
10. SDA
11. "RXD0B" - Board Tx (0-3v)
12. "TXD0B" - Board Rx
13.
14. DQB

### J5
1. ???
2. ???

# Schematic

See [here](https://github.com/opentrv/OpenTRV-Arduino-V0p2/blob/master/Arduino/hardware/V0p2_Main_PCB_REV7_DORM1_and_REV8/20141127/Relay_Module_Rev_B.pdf)

# Software

## Production-ready code
* Branch: [master](https://github.com/opentrv/OpenTRV-Arduino-V0p2)
* Config: CONFIG_REV8_SECURE_BHR

## Basic board test software

* See [here](https://github.com/opentrv/OpenTRV-Arduino-V0p2/tree/master/Arduino/hardware/V0p2_Main_PCB_REV7_DORM1_and_REV8/REV8HardwareTest)
