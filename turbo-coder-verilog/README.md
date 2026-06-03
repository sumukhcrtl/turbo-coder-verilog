# Turbo Encoder/Decoder — LTE Application (Verilog HDL)

RTL implementation of a 1/3-rate parallel concatenated Turbo Coder in Verilog HDL,
designed and simulated as a final year B.E. project (Electronics & Communication Engineering).
Synthesized on Xilinx Vivado 2018.3. Testbenches written for every module using Xilinx ISE
test fixture format.

---

## What Was Built

A complete Turbo Coder system — encoder and decoder — implemented at the RTL level in Verilog:

```
Turbo Encoder
├── RSC Encoder 1 (rsc.v)          — 256-state FSM, 8-bit shift register, LTE trellis
├── RSC Encoder 2 (rsc_2.v)        — second RSC on interleaved input
├── Pseudorandom Interleaver        — scrambles 8-bit input (interleaver.v)
├── Combiner (combiner.v)           — assembles 24-bit output: {RSC2_out, RSC1_out, systematic}
└── Clock Gating (agffclk.v)        — AGFF-based clock gate using rlatch + latch + XOR

Turbo Decoder
├── SISO Decoder x2 (siso_decoder.v) — 256-state parity-lookup MAP-based decoder
├── Deinterleaver (deinterleaver.v)   — inverse permutation of interleaved bits
├── Comparison logic                  — bitwise comparison of two SISO outputs
└── turbo_decoder.v                   — top-level: encoder → 2x SISO → deinterleaver → output
```

---

## Architecture Details

### RSC Encoder (`rsc.v`)

A 256-state Mealy FSM implementing the LTE Recursive Systematic Convolutional encoder
with an 8-bit shift register. The state transition table is implemented as a full
`case` statement covering all 256 states × 2 inputs = 512 transitions. Parity bits
are exported separately for use by the decoder.

- Input: 1-bit serial data
- Output: 1-bit encoded output + 8-bit parity state vector
- States: 256 (s0 to s255), encoded as `[7:0]`
- Reset: synchronous active-high

### Pseudorandom Interleaver (`interleaver.v`)

Implements a fixed 8-element pseudorandom permutation using a `case` counter:

```
Input order:  [0,1,2,3,4,5,6,7]
Output order: [1,2,5,0,6,7,3,4]
```

The deinterleaver (`deinterleaver.v`) applies the inverse permutation on `posedge clk`.
`int_de.v` connects them in series to verify round-trip correctness.

### Clock Gating (`agffclk.v`)

Custom clock gating cell built from primitives to reduce dynamic power:
- `rlatch` — negedge-triggered latch (samples enable on falling edge)
- `latch` — posedge-triggered latch
- `nwxor` — XOR with X/Z handling via `casex`
- Output: gated clock that only toggles when data changes

This prevents unnecessary toggling on sequential elements when data is stable —
targeting the 50% clock power contribution typical in synchronous VLSI designs.

### SISO Decoder (`siso_decoder.v`)

Implements a simplified MAP (Maximum A-Posteriori) decoder as a 256-entry lookup table.
For each parity state, the decoder maps the received encoded bit to the most likely
original bit using the reverse RSC trellis transitions. Two SISO decoders run in
parallel — one on the direct RSC path, one on the interleaved RSC path.

### Turbo Decoder (`turbo_decoder.v`)

Top-level decoder flow:
1. Feed received input through `turbo_encoder` to reconstruct parity sequences
2. Run `siso_decoder_1` on interleaved RSC parity + encoded output
3. Run `siso_decoder_2` on direct RSC parity + encoded output
4. Deinterleave SISO-1 output via `deinterleaver`
5. Bitwise compare both SISO outputs — agreement → decoded bit, mismatch → `x`
6. Serialize final `turbo_decoder_out` bit stream

---

## Repo Structure

```
turbo-coder-verilog/
├── README.md
├── rtl/
│   ├── agffclk.v              # Clock gating cell (rlatch + latch + nwxor)
│   ├── latch.v                # posedge D-latch primitive
│   ├── rlatch.v               # negedge D-latch primitive
│   ├── nwxor.v                # XOR with X/Z casex handling
│   ├── interleaver.v          # 8-bit pseudorandom interleaver (serial in, parallel out)
│   ├── interleaver_out.v      # Interleaver → parallel-to-serial conversion
│   ├── interleaver_paralell.v # Parallel-to-serial output stage
│   ├── interleaver_rsc.v      # Interleaver → RSC chain for second encoder path
│   ├── deinterleaver.v        # Inverse interleaver (parallel, clocked)
│   ├── int_de.v               # Interleaver + deinterleaver in series (round-trip test)
│   ├── in_out.v               # Serial-to-parallel shift register (8-bit, clocked)
│   ├── rsc.v                  # RSC encoder — 256-state FSM, 8-bit shift register
│   ├── rsc_2.v                # RSC encoder variant (output-delayed version)
│   ├── rsc_out.v              # RSC + parallel output accumulator
│   ├── rsc_interleaver_out.v  # Interleaved RSC + parallel output accumulator
│   ├── combiner.v             # Assembles 24-bit turbo encoder output
│   ├── divider.v              # Splits 24-bit combined word into 3×8-bit streams
│   ├── fifo.v                 # 8-entry 1-bit FIFO (write_en/read_en controlled)
│   ├── siso_decoder.v         # 256-state MAP lookup decoder
│   ├── temporary_connector.v  # Encoder → SISO → deinterleaver integration module
│   ├── turbo_decoder.v        # Full turbo decoder top module
│   └── [try.v, try2.v, try3.v, top_module.v] # Development scratch modules
└── tb/
    ├── turbo_encoder_test.v       # Top-level encoder testbench
    ├── turbo_decoder_test.v       # Top-level decoder testbench
    ├── rsc_test_bench.v           # RSC FSM unit test
    ├── rsc_out_test.v             # RSC + output accumulator test
    ├── rsc_interleaver_out_test.v # Interleaved RSC path test
    ├── combiner_test.v            # 24-bit combiner test
    ├── interleaver_test.v         # Interleaver permutation test
    ├── interleaver_out_test.v     # Interleaver + P2S test
    ├── interleaver_r_test.v       # Interleaver with different input pattern
    ├── interleaver_rsc_test.v     # Interleaver + RSC chain test
    ├── deinterleaver_test.v       # Deinterleaver permutation test
    ├── int_de_test.v              # Round-trip interleaver → deinterleaver test
    ├── in_out_test.v              # Serial-to-parallel shift register test
    ├── fifo_test1.v               # FIFO write/read test
    └── temporary_connecter_test.v # Integration test: encoder + SISO + deinterleaver
```

---

## How to Simulate (Xilinx Vivado / ISE)

### Compile and run encoder testbench

```tcl
# In Vivado Tcl console — compile all RTL then run encoder test
read_verilog rtl/latch.v rtl/rlatch.v rtl/nwxor.v rtl/agffclk.v
read_verilog rtl/interleaver.v rtl/interleaver_paralell.v rtl/interleaver_out.v
read_verilog rtl/interleaver_rsc.v rtl/in_out.v rtl/rsc.v rtl/rsc_out.v
read_verilog rtl/rsc_interleaver_out.v rtl/combiner.v
read_verilog rtl/deinterleaver.v rtl/siso_decoder.v rtl/turbo_decoder.v
read_verilog tb/turbo_encoder_test.v
launch_simulation
```

### Run decoder testbench

```tcl
read_verilog tb/turbo_decoder_test.v
launch_simulation
```

### Unit test — RSC encoder only

```tcl
read_verilog rtl/rsc.v tb/rsc_test_bench.v
launch_simulation
```

---

## Key Design Decisions

**Why 256 states in the RSC FSM?** The LTE Turbo code spec uses an 8-bit constraint length shift register. With 2^8 = 256 possible register states and 2 input values, the full trellis requires 512 state-transition entries. The complete table is implemented explicitly in `rsc.v`.

**Why clock gating?** In synchronous VLSI, clock buffers and flip-flops account for up to 50% of dynamic power. The `agffclk` module uses an active-low gated flip-flop (AGFF) topology — the enable signal is latched on the falling edge to prevent glitches, and the AND gate on the clock path suppresses toggling when data is stable.

**Why two separate SISO decoders?** The Turbo decoder uses iterative decoding — SISO-1 processes the interleaved RSC path, SISO-2 processes the direct RSC path. Their outputs are deinterleaved and compared bitwise. Bit positions where both agree are the decoded output; disagreements output `x` (erasure).

---

## Tools

| | |
|---|---|
| HDL | Verilog HDL (IEEE 1364-2001) |
| Synthesis & Simulation | Xilinx Vivado 2018.3 |
| Testbench format | Xilinx ISE Test Fixture |
| Target | FPGA (Xilinx Spartan / Artix family) |
| Project type | B.E. Final Year Project — Electronics & Communication Engineering |
