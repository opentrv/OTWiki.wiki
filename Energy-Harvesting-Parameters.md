Energy harvesting parameters based on measurements off TRV1.0

# Constants and Estimates
## Design parameters *(get Damon to check these!)*
- 90000 hr product lifetime (10 years).
- Top area ~20 cm^2 (based on a wild guess that the top is 5 cm in diameter).
- Room lit to 50 lux.
- Room lit 20% of the time.
- PV cell efficiency ~10%.

### Previous estimates/calcs
http://www.earth.org.uk/OpenTRV-archive.html#energyharvesting

## Energy consumption
- Motor consumption for complete extension and retraction: 7.1J@2.5V
    - Based on integrating an example motor consumption curve, measured with TRV on a radiator valve.
- Radio consumption: ignored.
- Active uC consumption: ignored.
- Sleep mode consumption: ignored.

# Super-capacitor feasibility
Estimates based on http://uk.farnell.com/bussmann-by-eaton/hv1030-2r7106-r/cap-super-10f-2-7v-rad/dp/2148486

## Required Capacity
Using energy storage equation
```
W = 0.5 * C * (V0^2-V1^2)

where:
- W = energy in J
- C = capacitance in F
- V0 = initial voltage
- V1 = final voltage after discharging

(2 * 7) / (2.7^2 - 2.2^2) = 5.83 F
```

## Lifetime Estimate
Using "10-degrees rule" from https://en.wikipedia.org/wiki/Supercapacitor#Lifetime
```
L = L0 * 2^((t0 - tx) / 10)

where:
- L = estimated lifetime in hours
- L0 = manufacturer quoted lifetime in hours
- t0 = manufacturer quoted temperature in C
- tx = design temperature in C

1000 * 2^((65 - 25) / 10) = 16000
```
Not enough but supercaps with a longer life do exist.

# Energy harvesting
To be done

# Links
https://en.wikipedia.org/wiki/Supercapacitor
https://www.researchgate.net/publication/261028996_Study_of_Supercapacitor_Aging_and_Lifetime_Estimation_According_to_Voltage_Temperature_and_RMS_Current

Useful life at 20C >10Y: http://uk.rs-online.com/web/p/products/1135876/