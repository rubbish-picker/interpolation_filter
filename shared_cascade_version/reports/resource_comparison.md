# True Prefix-Sharing Resource Comparison

## Compared architectures

- Current configurable core (`latest_version`): one shared MAC and one shared
  history bank, but each mode selects an independently defined filter path.
- Prefix-shared core (`shared_cascade_version`): one common
  `2x -> 2x -> 2x -> 16x` chain. The stage-2, stage-3, and stage-4 outputs are
  the 4x, 8x, and 128x modes.

The legacy configurable comparator was recorded with Vivado 2017.4; the final
prefix-shared core was regenerated with Vivado 2018.1. Both target
`XC7A35TFGG484-2`, 18-bit coefficients, 24-bit samples, and a 20 ns clock
constraint, so the deltas below are an architectural comparison rather than
an exact same-tool-version cell subtraction.

## Frequency-response audit

The Q1.17 coefficient response is audited across the complete output Nyquist
range, including all interpolation images.

| Input | Mode | Passband p-p | Passband min/max | Stopband | Result |
|---:|---:|---:|---:|---:|:---:|
| 44.1 kHz | 4x | 0.02323 dB | -0.01157 / 0.01166 dB | 77.58 dB | Pass |
| 44.1 kHz | 8x | 0.02325 dB | -0.01165 / 0.01160 dB | 77.58 dB | Pass |
| 44.1 kHz | 128x | 0.07738 dB | -0.03930 / 0.03808 dB | 77.69 dB | Pass |
| 48 kHz | 4x | 0.03991 dB | -0.02005 / 0.01987 dB | 76.13 dB | Pass |
| 48 kHz | 8x | 0.03982 dB | -0.02008 / 0.01973 dB | 76.14 dB | Pass |
| 48 kHz | 128x | 0.07836 dB | -0.03936 / 0.03900 dB | 76.20 dB | Pass |

## FIR-core post-synthesis resources

| Resource | Current configurable core | Prefix-shared core | Change |
|---|---:|---:|---:|
| Slice LUT | 739 | 771 | +32 (+4.33%) |
| Flip-flop | 1640 | 1785 | +145 (+8.84%) |
| DSP48E1 | 1 | 1 | unchanged |
| RAMB18 | 1 | 1 | unchanged |
| Effective ROM words | 686 x 18 | 338 x 18 | -50.73% |
| Post-synthesis WNS | 8.997 ns | 9.035 ns | +0.038 ns |

The fourth stage needs five additional 24-bit history words plus one pending
sample and extra control state. This explains most of the FF increase. The ROM
payload is halved, but both payloads still occupy one physical RAMB18, so the
reported BRAM primitive count does not change.

## Real-time scheduling

All six modes match the independent 24-bit fixed-point vectors exactly.
An additional structural regression proves that, for both sample rates, all
24 stage-2 samples from the 4x mode equal the stage-2 samples used internally
by the 8x and 128x modes, and all 48 stage-3 samples from the 8x mode equal the
stage-3 samples used internally by the 128x mode.

| Input/mode | Current busy cycles | Prefix-shared busy cycles | Available | New margin |
|---|---:|---:|---:|---:|
| 44.1 kHz, 4x | 133 | 131 | 1133 | 1002 |
| 44.1 kHz, 8x | 215 | 215 | 1133 | 918 |
| 44.1 kHz, 128x | 1039 | 1023 | 1133 | 110 |
| 48 kHz, 4x | 97 | 93 | 1041 | 948 |
| 48 kHz, 8x | 177 | 177 | 1041 | 864 |
| 48 kHz, 128x | 985 | 985 | 1041 | 56 |

The optimized final 16x stage uses 69 coefficients. The additional two taps
cost 16 clocks in 128x mode while retaining positive real-time margin.

## Historical pre-Ethernet board-top implementation

| Target | Version | LUT | FF | DSP | RAMB18 | Routed WNS |
|---|---|---:|---:|---:|---:|---:|
| TFT/DAC | Current | 6622 | 13354 | 2 | 1 | 4.931 ns |
| TFT/DAC | Prefix shared | 6699 | 13516 | 2 | 1 | 4.123 ns |
| External AD/DA | Current | 1494 | 3184 | 1 | 1 | 7.095 ns |
| External AD/DA | Prefix shared | 1518 | 3330 | 1 | 1 | 5.867 ns |

Both new tops have zero unrouted nets, zero routing errors, and zero DRC
errors. The remaining DRC messages are DSP pipeline recommendations. Estimated
TFT-top on-chip power is 0.089 W versus 0.090 W for the current version.

The final unified TFT/DAC/Ethernet top is reported separately in
`全国总决赛资源与达标报告.md`.

## Conclusion

True prefix sharing improves architectural reuse, halves the coefficient ROM
payload, exposes natural 4x/8x/128x cascade boundaries, and reduces 128x busy
cycles. It does not reduce DSP or physical BRAM count because the current core
already reached one DSP and one RAMB18. The measured cost is 26 LUT and 145 FF
in the standalone FIR core.

The canonical coefficients and audit are generated deterministically by the
included SciPy Parks-McClellan flow, then verified by RTL simulation and Vivado
implementation. The MATLAB source remains as an analytical reference model.
