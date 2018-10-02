# Data Formats
## Secure Sensors
The secure sensors, for example the TRV units, report back their data to the Secure Stats Hub, which then reports that data on the serial interface as a JSON-encoded array.

A standard reponse might look something like this (here formatted for clarity, it will be reported as a single compact line):
``` json
{
  "@":     "8CD3878ACDCE86BB",
  "+":     11,
  "O":     2,
  "vC|%":  200,
  "T|C16": 354
}
```

The actual fields returned will vary depending on various factors, such as the sensor type and whether the sensor thinks there's any data worth returning. This means you may have to listen to several reports to get a full set of data.

``` text
@     : string  - The unique identifier of the reporting sensor, a 16-byte hexadecimal string.

+     : int     - The sequence number, and should increase by one for each report received.
                  Gaps could indidicate lost reports.

O     : int     - A determination of room occupancy.
                  0 unknown, 1 vacant, 2 possibly occupied, 3 defintiely occupied

L     : int     - The current light level 0-255 (uncalibrated).

vC|%  : int     - Valve movement Cumulative (%).

T|C16 : int     - The room temperature in 16ths of a °C.

vac|h : int     - Vacancy time in hours.

H|%   : int     - The relative Humidity (%).

B|cV  : int     - The battery voltage, in centiVolts.

v|%   : int     - The valve open status, as a percentage of fully open.

tT|C  : int     - The target room temperature in °C.

tS|C  : int     - The energy-saving temperature setback in °C.

vac   : int     - number of hours of vacancy.

gE    : int     - number of days until main energy savings are enabled.

cV|%  : int     - Cumulative valve movement as a percentage.

err   : int     - error report. See [error table]https://github.com/opentrv/OTRadioLink/blob/f7fc1fdf4728a3608cc15cdebf8ec83d5254c87b/content/OTRadioLink/utility/OTV0P2BASE_ErrorReport.h#L72).

```