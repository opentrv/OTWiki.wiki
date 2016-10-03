## Aim
Test if the valve drive mechanism will survive 10 years worth of movement.

## Method
- Run valves attached to various valve bases for an accelerated 10 year cycle. This can be done with motor current consumption firmware.
- Impractical to run several devices whilst counting endstops. Better ways:
    - Add stop point to firmware. Problem is that the endstop is not always detected correctly.
    - Estimate based on total time run.
- Need to determine metrics. Suggestions:
    - Whether complete failure occurs.
    - Drive efficiency.
    - Incorrect endstop detection frequency may indicate mechanism jamming (how to measure this?).

## Notes
- Takes about a day to do 1 years worth of movement.
- Could estimate the affect of mechanical wear on the drive mechanism by using a constant voltage source and measuring current over the lifetime.
- Can test wear on valve base in parallel (i.e. pin condition, spring stiffness etc.)