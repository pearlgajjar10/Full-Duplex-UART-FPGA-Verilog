# Full-Duplex UART on FPGA (Verilog HDL)

A modular, full-duplex 8N1 UART (9600 baud) designed in **Verilog HDL** and implemented on **Altera DE2 (Cyclone II)** FPGA boards from a 50 MHz system clock. Simulated in **ModelSim**, synthesized in **Quartus II**, and validated on hardware across two cross-connected DE2 boards via GPIO.

## Key Features
* **Baud Rate Generator:** Generates 9600-baud TX ticks (`0–5207`) and 16x oversampling RX ticks (`0–324`) from a 50 MHz clock using two synchronous counters.
* **UART Transmitter:** 4-state FSM (`IDLE`, `START`, `DATA`, `STOP`) that serializes 8-bit parallel inputs LSB-first with a `busy` status flag.
* **UART Receiver:** 3-state FSM with a 2-flip-flop input synchronizer and 16x oversampling (mid-bit sampling) to reconstruct incoming serial frames cleanly, asserting `rdy` when a byte arrives.
* **Full-Duplex Operation:** Independent TX and RX paths allow simultaneous two-way data transfer between two FPGA boards over GPIO.

## Repository Contents
* `uart_baud_gen.v` — Dual-counter baud rate generator for TX (1x) and RX (16x) enable ticks.
* `uart_tx.v` — 4-state parallel-to-serial transmitter FSM.
* `uart_rx.v` — 3-state serial-to-parallel receiver FSM with 2-FF synchronizer and mid-bit sampling.
* `uart_top.v` — Top-level full-duplex module integrating the baud generator, TX, and RX blocks.
* `tx_top.v` & `rx_top.v` — Standalone transmitter and receiver top-level wrappers for individual module testing.
* `uart_report.pdf` — Technical report containing FSM diagrams, Quartus II RTL schematics, ModelSim simulation waveforms, and hardware validation photos.
