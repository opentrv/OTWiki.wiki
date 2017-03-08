Rather than just chuck devices into homes and hope that they work, better is to be able to show up front that:
- There is a sound physical model behind their function, across the range of target installations.
- The software and hardware actually does what is expected.

The second is to some extent taken care of by suitable unit tests, CI, etc.  The former can also be folded into such tests.

The first requires some modelling, partly theoretical, and partly driven and validated by actual field data.  There will be various levels of complexity and various parameters to cover different situations.

We want to test against different cases, such as:
- Poor insulation.
- Good insulation.
- Weak boiler.
- Multiple radiators.
- Poorly positioned radiators (e.g. covered by curtains, blocked by cabinet).
- Different radiator temperatures.

# Design
## Model Assumptions
- All 6 surfaces of room are exposed to the same temperature.
- All thermal capacitances in the room (except due to air) can be lumped together.
- Only heat source is the radiator (no heating due to solar gain, electronic appliances etc, secondary heating devices).
- Only heat loss is to outside world.
- Room temperature does not affect outside world temperature.
- Adjoining rooms can be ignored (original model is a single room house floating in the air)
- Air in room is heated uniformly.
- No phase transitions (e.g. ice -> water -> steam)

## Parameter Assumptions

## Basic Model
<Schematic here>

## Equations
### Conservation of energy
Q\_room = sum(Q\_x)

where:
- Q\_ is heat energy in the room in J.
- Q\_x represents each heat flow into/out of the room, in J.

This can be expressed in a discrete system as:
Q\_room[n+1] = Q\_room[n] + sum(dQ\_x[n])

where dQ_x is the first derivative of each heat flow, in W.

### Fourier Law
dq = -k(dT/dx)

where:
- dq is heat flux density in W/m^2
- k is thermal conductivity of the wall in W/(m K)
- T is the temperature in K
- x is the thickness of the wall in m.

Solving for a wall of known size A and known thickness gives:
dQ = UA(delta\_T)
where:
- dQ is heat flow rate in W.
- U = k/x
- delta\_T is the difference in temperature on either side of the wall in K.

### Heat Capacity
C = Q/delta\_T

where:
- C is the heat capacity of a material in J/K.
- delta\_T is the temperature change in K.

### Table of heat flows and stores.
| Heat flow | Equation |
| :--- | ---|
| Radiator | dQ\_rad = U\_rad * (T\_rad - T\_room) |
| Heat Loss | dQ\_walls = U\_walls * (T\_outside - T\_room) |
| Thermal capacitance of objects in room | Q\_misc = T\_obj |
| Thermal capacitance of air in room | Q\_air = T\_room |

## Problems/stuff left to solve
- Radiator heat up lags behind opening valve.
- Don't have nice data to validate model against.
- No idea how the reported valve open % correlates to heat flow from the radiator
- No idea how the reported valve open % correlates to the actual amount the valve is open!  (Though it is probably monotonic within a single stroke, ie if the direction does not change.)

## Misc potentially useful links
- www.esru.strath.ac.uk/Programs/ESP-r.htm
- https://learn.openenergymonitor.org/sustainable-energy/building-energy-model/dynamicmodel
- http://mooseframework.org/