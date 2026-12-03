# Full-Duplex UART on FPGA (Verilog HDL)

A full-duplex UART written from scratch in **Verilog HDL** (Quartus II / ModelSim) and validated on **Altera DE2 (Cyclone II EP2C35F672C6)** FPGA boards. Implements **8N1 serial communication at 9600 baud** from a **50 MHz** clock, letting two cross-connected boards send and receive 8-bit data at the same time over GPIO pins.

## Key Features

* **Dual-Counter Baud Generator:** Divides the 50 MHz clock into single-cycle timing pulses: a 13-bit counter (`0–5207`) for 9600 Hz transmission (`tx_enb`) and a 9-bit counter (`0–324`) for 16× receiver oversampling (`rx_enb` at 153.6 kHz).
* **4-State Transmitter FSM:** Loads an 8-bit input (`data_in`) on `wr_enb`, steps through `IDLE`, `START`, `DATA`, and `STOP` states to send bits LSB-first, and raises a `busy` flag while transmitting.
* **3-State Receiver FSM (16× Oversampling):**
  i. **2-Flip-Flop Synchronizer:** Passes the incoming `rx` signal through two flip-flops (`rx_sync1`, `rx_sync2`) to prevent timing glitches across separate board clocks.
  ii. **Mid-Bit Sampling:** Checks the start bit across 16 ticks (`sample == 15`) and reads each data bit right at its center (`sample == 8`) to avoid noise errors.
  iii. **Data Ready Handshake:** Verifies the stop bit, outputs the received byte on `data_out[7:0]`, and sets `rdy` until cleared by `rdy_cr`.
* **Two-Board Hardware Validation:** Programmed onto two DE2 boards linked via `TX`, `RX`, and common `GND` GPIO pins to transfer toggle-switch inputs to green LEDs simultaneously in both directions.

## Repository Contents

* `uart_baud_gen.v` — Generates 9600 baud TX and 16× RX timing pulses from the 50 MHz clock.
* `uart_tx.v` — 4-state transmitter module that converts 8-bit parallel data into serial output.
* `uart_rx.v` — 3-state receiver module with 2-FF input sync and 16× mid-bit sampling.
* `uart_top.v` — Top-level full-duplex module wiring the baud generator, TX, and RX together for the DE2 board.
* `tx_top.v` & `rx_top.v` — Separate top-level wrappers used to test the transmitter and receiver individually on hardware.
* `uart_report.pdf` — Complete project report with FSM diagrams, Quartus II RTL schematics, ModelSim waveforms, and hardware test photos.
