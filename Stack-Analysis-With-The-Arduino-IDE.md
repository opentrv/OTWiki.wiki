- https://gcc.gnu.org/onlinedocs/gnat_ugn/Static-Stack-Usage-Analysis.html
- https://mcuoneclipse.com/2015/08/21/gnu-static-stack-usage-analysis/

# Aim
- [x] To produce a compile time report of stack usage per function.
- [ ] To estimate the max stack usage of an application.

# Method
See:
GCC has the -fstack-usage flag, which outputs the stack usage in .su files next to their corresponding .o file.
Unfortunately, this fails silently when -flto is used.

__Warning!__ Disabling -flto may cause a large increase in code size/cause your project to fail to link. Make sure you back up platform.txt!

To produce a stack usage report in the Arduino environment:
1. Backup `platform.txt` (found in `arduino/hardware/arduino/avr/`).
1. Edit `platform.txt`:
    1. Replace `-flto` with `-fstack-usage` at the end of the line beginning with `compiler.cpp.flags`
1. Compile your application. If you are compiling with verbose output, you should see something like this in the output window:
    ```
    "/opt/arduino/hardware/tools/avr/bin/avr-g++" -c -g -Os -Wall -Wextra -std=gnu++11 -fpermissive -fno-exceptions -ffunction-sections -fdata-sections -fno-threadsafe-statics -MMD -fstack-usage -mmcu=atmega328p -DF_CPU=1000000L -DARDUINO=10804 -DARDUINO_AVR_V0P2 -DARDUINO_ARCH_AVR   "-I/opt/arduino/hardware/arduino/avr/cores/arduino" "-I/opt/arduino/hardware/arduino/avr/variants/standard" "/opt/arduino/hardware/arduino/avr/cores/arduino/new.cpp" -o "/tmp/arduino_build_347144/core/new.cpp.o"
    ```
1. Navigate to the build directory (in `/tmp/arduino_build_...` on linux). There should be a .su file for each .o file in the core, libraries and sketch folders.
    ```
    Example contents of the sketch folder:

    [denzo@localhost arduino_build_347144] $ tree sketch
    sketch
    ├── REV7RadValve.ino.cpp        <- Original .cpp file.
    ├── REV7RadValve.ino.cpp.d
    ├── REV7RadValve.ino.cpp.o      <- Object (.o) file.
    └── REV7RadValve.ino.cpp.su     <- Corresponding stack usage output.

    Contents of REV7RadValve.ino.cpp.su (truncated):
    > OTV0P2BASE_Sensor.h:160:21:virtual uint8_t OTV0P2BASE::SimpleTSUint8Sensor::get() const	2	static
    > OTV0P2BASE_Actuator.h:79:21:virtual uint8_t OTV0P2BASE::SimpleTSUint8Actuator::get() const	2	static
    > OTV0P2BASE_Sleep.h:216:20:uint8_t OTV0P2BASE::getSubCycleTime()	2	static
    > OTV0P2BASE_SensorSHT21.h:62:23:virtual uint8_t OTV0P2BASE::HumiditySensorBase::read()	2	static
    > OTV0P2BASE_SensorSHT21.h:65:20:virtual bool OTV0P2BASE::HumiditySensorBase::isValid(uint8_t) const	2	static
    > OTV0P2BASE_SensorSHT21.h:69:40:virtual const __FlashStringHelper* OTV0P2BASE::HumiditySensorBase::tag() const	2	static
    > OTV0p2_Board_IO_Config.h:120:13:void OTV0P2BASE::LED_HEATCALL_ON()	2	static
    > OTV0p2_Board_IO_Config.h:121:13:void OTV0P2BASE::LED_HEATCALL_OFF()	2	static
    > OTV0p2_Board_IO_Config.h:127:13:void OTV0P2BASE::LED_HEATCALL_ON_ISR_SAFE()	2	static
    ```

1. In order to restore your build configuration to the default Arduino version, replace `platform.txt` with the backup.
