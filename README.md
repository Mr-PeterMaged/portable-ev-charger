# Portable charger for electric vehicles

A van with a battery drives to a stranded electric car and charges it. This project sizes the battery and charger for four cars, three chemistries and ten power levels, then simulates the best idea in Simscape, down to the 50 kHz switching. Built in MATLAB, Simulink and Simscape (R2019b). Based on [MathWorks challenge project 216](https://github.com/mathworks/MATLAB-Simulink-Challenge-Project-Hub/tree/main/projects/Portable%20Charging%20System%20for%20Electric%20Vehicles).

![Study](results/study.png)

## Main results

Cheapest set-up to add 100 km, starting at 10% charge and 25 °C, with an LFP van battery:

| Car | Van battery | Charger | Time | Cars per day | Cost per car |
|---|---|---|---|---|---|
| Nissan Leaf 40 | 120 kWh | 30 kW | 34 min | 6.4 | $57 |
| Tesla Model 3 RWD | 120 kWh | 40 kW | 22 min | 7.5 | $49 |
| VW ID.4 | 120 kWh | 30 kW | 37 min | 5.9 | $62 |
| Hyundai Ioniq 5 (800 V class) | 120 kWh | 30 kW | 36 min | 6.0 | $61 |

- **For 100 km, 30 to 40 kW is enough.** The van can carry about 1 tonne of equipment, so the battery runs out before a faster charger pays off.
- **For short rescues, go fast.** Adding 20 km to an ID.4 is cheapest with 60 kWh and 100 kW: 2 minutes of charging and $31 per car.
- **LFP costs slightly less than NMC** per visit. NMC does the same job 250 kg lighter. LTO is too heavy.
- **Cold costs energy.** At -10 °C the transfer efficiency at 50 kW falls from 94% to 88%.

## How it works

- `simulate_transfer.m` runs whole sessions in 5 s steps for many designs at once. The charger holds constant power, then constant voltage, and backs off for the car's limits and for heat.
- The converter is an isolated dual active bridge. `dab.m` computes its current, losses and soft switching from the phase shift.
- `session_cost.m` turns time, battery wear, equipment, energy and labour into a cost per car.
- `session.slx` simulates a full session with two custom battery components and a charge controller. `dab_switched.slx` simulates every switching event.

![Simscape](results/simscape.png)

## Checks

- The Simscape session matches the fast model: same duration, voltages within 0.07% RMS and temperatures within 0.01 °C.
- The switched converter delivers the calculated power within 0.3% and the calculated RMS current within 0.01%.
- The charger never exceeds the car's voltage or power limit.

## Run it

```matlab
run_tests      % all checks, under 1 min
run_study      % all results above, under 1 min
```

Needed: Simulink, Stateflow (for MATLAB Function blocks) and Simscape.

## Limits

- Car data are approximate public figures. Cell data, converter losses and prices are assumed, not measured.
- Costs assume one van, 8 hours a day, 30 minutes of driving per visit and full demand.
- The best 100 km designs sit at the largest battery the van can carry, so payload drives the answer.
- Real cars need a CCS or CHAdeMO handshake, insulation checks and approval. These are not modelled. This is a study, not a design to build.

## Licence

[MIT](LICENSE)
