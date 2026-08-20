 SPI Controller using Verilog

Description

This project implements an 8-bit SPI Master Controller using Verilog HDL.

The controller transmits an 8-bit data value through MOSI and receives an 8-bit data value through MISO.

 Features

- 8-bit SPI data transfer
- SPI Master
- MOSI output
- MISO input
- SPI clock generation
- Chip Select control
- Busy signal
- Transfer Done signal
- Testbench with a simple SPI slave model

Files

- `spi_controller.v` - SPI controller design
- `spi_controller_tb.v` - Testbench
- `README.md` - Project documentation

SPI Signals

| Signal | Direction | Description |
|--------|-----------|-------------|
| `clk` | Input | System clock |
| `reset` | Input | Active-high reset |
| `start` | Input | Starts SPI transfer |
| `data_in` | Input | 8-bit transmit data |
| `data_out` | Output | 8-bit received data |
| `busy` | Output | HIGH during transfer |
| `done` | Output | HIGH when transfer completes |
| `spi_clk` | Output | SPI clock |
| `mosi` | Output | Master Out Slave In |
| `miso` | Input | Master In Slave Out |
| `cs` | Output | Chip Select |

 Example

Transmit:

```text
DATA_IN = A5