# Lab 3 – Combinational-Circuit Building Blocks

**Target Board:** Digilent Nexys A7-100T  
**Toolchain:** Xilinx Vivado  

## Overview
This project builds combinational digital subsystems and integrates them on the Nexys A7-100T FPGA using seven-segment displays:
1. **Part 1 (`prior_encoder_test`)**: Uses a parameterized 16-to-4 priority encoder (`priority_encoder_generic`) and hexadecimal-to-seven-segment decoder (`hex2sseg`) to display the hex index of the highest asserted switch (`SW15–SW0`) on a single seven-segment digit.
2. **Part 2 (`first_sseg_driver` & `first_sseg_driver_test`)**: Combines a parameterized binary decoder (`decoder_generic`) and `hex2sseg` into a single-digit selector driver (`active_digit`, `num`, `DP_ctrl`) and tests it with a 3-bit input `X` (`SW2–SW0`).
3. **Part 3 (`simple_calc_first_sseg`)**: Connects the simple calculator (`simple_calc`) and 8-bit binary-to-BCD converter (`bin2bcd`) through a parameterized 4-to-1 multiplexer (`mux_4x1_nbit`) into `first_sseg_driver` to display 3-digit unsigned BCD results one digit at a time on seven-segment digits 4–6 (`SW9–SW8` digit select).

---

## Architecture & Module Hierarchy

### Part 1: Priority Encoder Display (`prior_encoder_test`)
* **`priority_encoder_generic`**: Encodes the 16 switch inputs (`SW15–SW0`, with `SW15` having highest priority) into a 4-bit output representing the highest active bit index.
* **`hex2sseg`**: Converts the 4-bit encoded value into seven-segment cathode/segment control signals (`sseg`), with a single anode enabled (`AN` active-low `0`) and decimal point (`DP`) turned off.

### Part 2: Rudimentary Seven-Segment Driver (`first_sseg_driver` & `first_sseg_driver_test`)
* **`first_sseg_driver`**:
  * Inputs: `active_digit[2:0]` (selects one of eight seven-segment digits), `num[3:0]` (hex/binary digit value), `DP_ctrl` (decimal point control).
  * Outputs: Seven-segment display control signals (`sseg`, `AN`, `DP`) driven via `decoder_generic` and `hex2sseg`.
* **`first_sseg_driver_test`**: Connects a 3-bit input `X` (`SW2–SW0`) to both `active_digit` and `num` so setting `X` to `k` (`0` to `7`) activates digit `k` and displays `k`.
* **Fast Switching Question (30+ Hz)**: If `X` changes at 30 Hz or faster (at or above the human eye's persistence-of-vision threshold), the human eye perceives multiple digits (`0` through `7`) appearing simultaneously or flickering rather than stepping through distinct single digits. Because only one digit is active at any instant without fast time-multiplexing duty control, brightness per digit drops and overlapping ghosting/flicker occurs.

### Part 3: BCD Calculator Display (`simple_calc_first_sseg`)
* **Arithmetic & BCD Conversion**: Uses `simple_calc` (4-bit addition `op_sel = 00`, subtraction `op_sel = 01`, multiplication `op_sel = 1x` with `X[3:0]` and `Y[3:0]`) and `bin2bcd` to convert the unsigned result into a 12-bit BCD value (three 4-bit digits: hundreds, tens, ones).
* **Digit Selection & Display**: Splits the 12-bit BCD result into three 4-bit digits connected to `mux_4x1_nbit`, controlled by selector switches (`SW9–SW8`) to drive `first_sseg_driver` across seven-segment digits `4` through `6`.

---

## Board I/O Mapping (Nexys A7-100T)

### Part 1: `prior_encoder_test`
| Signal | Board I/O | Description |
| :--- | :--- | :--- |
| Priority inputs (16-bit) | `SW15 – SW0` | 16 inputs; `SW15` has highest priority |
| Seven-segment segments | Seven-segment LEDs (`sseg`) | Output from `hex2sseg` |
| Active digit anode | Selected `AN` (`0`) | Single digit enabled (`DP` off) |

### Part 2: `first_sseg_driver_test`
| Signal | Board I/O | Description |
| :--- | :--- | :--- |
| `X[2:0]` | `SW2 – SW0` | Selects both `active_digit` (`0–7`) and displayed value `num` |
| `sseg`, `AN`, `DP` | Seven-segment display | Driven by `first_sseg_driver` |

### Part 3: `simple_calc_first_sseg`
| Signal | Board I/O | Description |
| :--- | :--- | :--- |
| `X[3:0]` | `SW3 – SW0` | First 4-bit operand |
| `Y[3:0]` | `SW7 – SW4` | Second 4-bit operand |
| Digit select | `SW9 – SW8` | Selects active seven-segment digit (`4`, `5`, `6`, `7`) |
| `op_sel[1:0]` | `SW15 – SW14` | `00`: Add, `01`: Subtract, `1x`: Multiply |
| BCD output | Seven-Segment7 – Seven-Segment4 | Displays selected BCD digit on digits `4–6` |
| `carry_out` | `LED14` | Adder/subtractor carry-out flag |
| `overflow` | `LED15` | Adder/subtractor overflow flag |

---

## Verification & Deliverables

### Testbench Simulations & Schematics
* **Testbench Screenshots**: `<!-- Embed testbench simulation screenshots here -->`
* **Part 1 Schematic (`prior_encoder_test`)**: `<!-- Embed Part 1 schematic here -->`
* **Part 2 Schematic (`first_sseg_driver`)**: `<!-- Embed Part 2 driver schematic here -->`
* **Part 3 System Schematic (`simple_calc_first_sseg` black-box view)**: `<!-- Embed Part 3 system schematic here -->`

---

## Repository Contents
* Starter & reused modules: `priority_encoder_generic.v`, `hex2sseg.v`, `decoder_generic.v`, `mux_4x1_nbit.v`, `simple_calc.v`, `bin2bcd.v`, `add_3.v`, `adder_subtractor.v`, `csa_multiplier.v`, `mq_4bit.v`, `rca_nbit.v`, `full_adder.v`, `half_adder.v`, `mux_2x1_8bit.v`
* Lab 3 modules: `prior_encoder_test.v`, `first_sseg_driver.v`, `first_sseg_driver_test.v`, `simple_calc_first_sseg.v`
* Testbenches (`*_tb.v`) and Nexys A7-100T constraints (`.xdc`)
