# Gray Counter
A parameterizable Gray Counter implemented in Verilog with verification using SystemVerilog Testbench.

Clone the Repo:
```
git clone https://github.com/pletnevAE/gray_counter.git
```

## Overview
A Gray counter is a digital counter whose state sequence is represented in Gray code. The key feature of Gray code is that when transitioning from one number to the next, only one bit changes.

In traditional binary counters, several bits are toggled simultaneously when transitioning between certain states (for example, from `011` to `100`). Due to the inherent delay spread in the crystal (clock skew, different trace lengths), the bits cannot change at exactly the same time, leading to brief false states at the outputs (a race condition or glitch). Gray code physically eliminates this problem.

Typical applications:
+ Asynchronous FIFO (First-In, First-Out);
+ Power Consumption Reduction.

## Architecture
The module is designed using a separate block for combinational logic and a separate block for sequential logic (updating the flip-flops on the clock edge). Key implementation features:
+ Output size parameterization;
+ Asynchronous Active-Low reset (`rst_n`) is used;
+ In addition to the output, the Gray code also has a binary equivalent output.

![alt text](img/RTL.png)

## Interface
### Parameters:
| Parameter | Default Value | Description |
|:--:|:--:|:--:|
| `WIDTH` | 8 | Output data width |

### Signals:
| Port | Direction | Width | Description |
|:--:|:--:|:--:|:--:|
| `clk` | Input | 1 | Clock Signal |
| `rst_n` | Input | 1 | Asynchronous Active-Low Reset |
| `clk_enable` | Input | 1 | Input strobe signal|
| `gray_out` | Output | `WIDTH` | Gray code output |
| `bin_out` | Output | `WIDTH` | Binary code output |

## Utilization
The project was synthesized for the 10M50DAF484C6GES FPGA on the DE10-Lite board using Quartus 22.1 Standard Edition.

For `WIDTH = 8`, without additional optimization modes, the following results were obtained:
| FPGA | LUT | FF | Fmax, MHz | Hold Slack, ns | Setup Slack, ns |
|:--:|:--:|:--:|:--:|:--:|:--:|
| 10M50DAF484C6GES | 17 | 16 | 407.0 | 0.499 | 17.543 |

## Simulation
Simulation was performed in ModelSim 10.6d. The **testbench.sv** file is a self-checking testbench with a reference model of the Gray Counter.

The clock signal frequency is set by the `CLK_PERIOD` parameter. The number of cycles of the active reset signal is set by the `RESET_CYCLES` parameter. The number of stimulus cycles is specified by the `TEST_CYCLES` parameter.

If errors are detected, the testbench prints the total number of errors at the end of simulation.

In case of successful verification, the following message is displayed in the console:
```
[PASS] GRAY COUNTER MODULE TESTS PASSED!
```
Waveforms window:
![alt text](img/waveforms1.png)
![alt text](img/waveforms2.png)