# Full-Duplex UART on FPGA (Verilog HDL)

A full-duplex **8N1 UART (9600 baud)** built from scratch in **Verilog HDL** (Quartus II / ModelSim) and validated on **Altera DE2 (Cyclone II EP2C35F672C6)** boards. Runs off a **50 MHz** clock to enable simultaneous two-way 8-bit data transfer over GPIO.

## Key Features

* **Dual-Counter Baud Generator:** Divides the 50 MHz clock into enable pulses using a 13-bit counter (`0–5207`) for 9600 Hz TX (`tx_enb`) and a 9-bit counter (`0–324`) for 16× RX oversampling (`rx_enb` at 153.6 kHz).
* **4-State Transmitter FSM:** Loads 8-bit input (`data_in`) on `wr_enb`, shifts bits out LSB-first across `IDLE`, `START`, `DATA`, and `STOP` states, and asserts `busy` during transmission.
* **3-State Receiver FSM (16× Oversampling):**
  i. **2-FF Synchronizer:** Passes `rx` through two flip-flops (`rx_sync1`, `rx_sync2`) to prevent cross-board clock glitches.
  ii. **Mid-Bit Sampling:** Verifies the start bit over 16 ticks and samples each data bit at its center (tick `8`) for noise immunity.
  iii. **Data Handshake:** Checks the stop bit, outputs `data_out[7:0]`, and raises `rdy` until cleared by `rdy_cr`.
* **Two-Board Hardware Validation:** Cross-connected two DE2 boards via `TX`, `RX`, and `GND` GPIO pins to transfer switch inputs to LEDs simultaneously in both directions.

## Repository Contents

* `uart_baud_gen.v` — Generates 9600 baud TX and 16× RX enable pulses from the 50 MHz clock.
* `uart_tx.v` — 4-state parallel-to-serial transmitter FSM.
* `uart_rx.v` — 3-state serial-to-parallel receiver FSM with 2-FF sync and 16× mid-bit sampling.
* `uart_top.v` — Top-level full-duplex UART connecting all modules to DE2 switches, keys, LEDs, and GPIO.
* `tx_top.v` & `rx_top.v` — Standalone TX and RX wrappers for individual hardware testing.
* `uart_report.pdf` — Full report with FSM diagrams, RTL schematics, ModelSim waveforms, and hardware test photos.
