# Full-Duplex UART on FPGA (Verilog HDL)

A full-duplex **8N1 UART at 9600 baud** written in Verilog and implemented on the **Altera DE2 board**. Simulated in ModelSim, synthesized in Quartus II, and validated on hardware using two boards connected through GPIO.

## Key Features

* **Baud Rate Generator:** Two counters on the `50 MHz` clock give separate TX and RX enable pulses in a single clock domain.
* **Transmitter:** 4-state FSM (Idle, Start, Data, Stop) that sends 8 data bits LSB first and drives a `busy` flag.
* **Receiver:** 3-state FSM with a 2-FF synchronizer and **16x oversampling**, sampling each bit at mid-bit and setting `rdy` after a valid stop bit.
* **Full Duplex:** TX and RX run independently, so both directions work at the same time.

## Repository Contents

* `uart_baud_gen.v`, `uart_tx.v`, `uart_rx.v`, `uart_top.v` — Verilog source for the baud generator, transmitter, receiver and top module.
* `tx_top.v`, `rx_top.v` — [one line on what these are]
* `uart_report.pdf` — Full report with RTL views, flow charts, simulation waveforms and hardware validation.
