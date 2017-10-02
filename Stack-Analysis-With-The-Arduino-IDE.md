This guide was tested on Fedora 26 with Arduino 1.8.x. It should work on other platforms, but file paths may be different.

# Aim
- [x] To produce a compile time report of stack usage per function.
- [ ] To estimate the max stack usage of an application.

# Method
See:
- https://gcc.gnu.org/onlinedocs/gnat_ugn/Static-Stack-Usage-Analysis.html
- https://mcuoneclipse.com/2015/08/21/gnu-static-stack-usage-analysis/

GCC has the -fstack-usage flag, which outputs the stack usage in .su files next to their corresponding .o file.
Unfortunately, this fails silently when LTO (Link Time Optimization) is used.

__Warning!__ Disabling LTO may cause a large increase in code size/cause your project to fail to link.

To produce a stack usage report in the Arduino environment:
1. Create `platform.local.txt` in `arduino/hardware/arduino/avr/` (it should be in the same folder as `platform.txt`) with the following entries:
    ```
    compiler.c.extra_flags=
    compiler.c.elf.extra_flags=
    compiler.S.extra_flags=
    compiler.cpp.extra_flags=
    compiler.ar.extra_flags=
    compiler.objcopy.eep.extra_flags=
    compiler.elf2hex.extra_flags=
    ```    
1. Append the following options to `compiler.c.extra_flags=` and `compiler.cpp.extra_flags=`, separated by spaces:
    1. To disable LTO: `-fno-lto`  **Stack analysis will fail without this option!**
    1. To output stack usage reports: `-fstack-usage`
    1. To print a warning for functions that exceed a particular amount of stack in bytes (e.g. 100 bytes): `-Wstack-usage=100`
    1. Example platform.local.txt with all three options:    
        ```
        compiler.c.extra_flags=-fno-lto -fstack-usage -Wstack-usage=100
        compiler.c.elf.extra_flags=
        compiler.S.extra_flags=
        compiler.cpp.extra_flags=-fno-lto -fstack-usage -Wstack-usage=100
        compiler.ar.extra_flags=
        compiler.objcopy.eep.extra_flags=
        compiler.elf2hex.extra_flags=
        ```
1. Compile your application. If you are compiling with verbose output, you should see something like this in the output window:
    ```
    "/opt/arduino/hardware/tools/avr/bin/avr-g++" -c -g -Os -Wall -Wextra -std=gnu++11 -fpermissive -fno-exceptions -ffunction-sections -fdata-sections -fno-threadsafe-statics -MMD -flto -mmcu=atmega328p -DF_CPU=1000000L -DARDUINO=10804 -DARDUINO_AVR_V0P2 -DARDUINO_ARCH_AVR -fno-lto -fstack-usage -Wstack-usage=100  "-I/opt/arduino/hardware/arduino/avr/cores/arduino" "-I/opt/arduino/hardware/arduino/avr/variants/standard" "-I/home/denzo/Arduino/libraries/OTRadioLink" "-I/home/denzo/Arduino/libraries/OTAESGCM" "-I/opt/arduino/hardware/arduino/avr/libraries/Wire/src" "-I/home/denzo/Arduino/libraries/OTAESGCM/utility" "/home/denzo/Arduino/libraries/OTAESGCM/utility/OTAESGCM_OTAESGCM.cpp" -o "/tmp/arduino_build_154366/libraries/OTAESGCM/utility/OTAESGCM_OTAESGCM.cpp.
    
    
    These lines will only be printed if `-Wstack-usage=100` is passed into the compiler:
    
    /home/denzo/Arduino/libraries/OTAESGCM/utility/OTAESGCM_OTAESGCM.cpp: In member function 'virtual bool OTAESGCM::OTAES128GCMGenericBase::gcmEncryptPadded(const uint8_t*, const uint8_t*, const uint8_t*, uint8_t, const uint8_t*, uint8_t, uint8_t*, uint8_t*)':
    /home/denzo/Arduino/libraries/OTAESGCM/utility/OTAESGCM_OTAESGCM.cpp:513:6: warning: stack usage might be 128 bytes [-Wstack-usage=]
     bool OTAES128GCMGenericBase::gcmEncryptPadded("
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

1. In order to restore your build configuration to the default Arduino version, remove/rename `platform.local.txt`.
