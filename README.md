# Lab 2: FSMs and RTL Design

**Greatest Common Divisor (GCD) Processor**  
_Master of Continuing Education in Microelectronic Design_



## 1. Objectives

In this lab, you will design, implement, and verify a digital processor that computes the **Greatest Common Divisor (GCD)** of two input numbers.
The main goals are:

* Apply the **FSM + datapath methodology** for RTL design.
* Separate the **datapath** and the **controller** in the implementation.
* Practice **SystemVerilog coding** for both structural and behavioral FSMs.
* Verify functionality using a **testbench**.
* Prepare the project for **synthesis** with Vivado.


## 2. Problem Description

The system receives two **N-bit unsigned integers** (`id_x` and `id_y`) and calculates their GCD using the iterative subtraction algorithm:

```text
Rx = X
Ry = Y
while (Rx != Ry):
  if (Rx > Ry):
    Rx = Rx - Ry
  else:
    Ry = Ry - Rx
gcd = Rx
```

### Interface Signals

* **Inputs**

  * `id_x`, `id_y`: 8-bit input operands.
  * `ic_val`: input valid signal (high for one cycle when inputs are ready).
  * `ic_clk`: clock signal.
  * `ic_rstn`: active-low reset signal.

* **Outputs**

  * `od_gcd`: 8-bit result of the GCD.
  * `oc_val`: output valid (high for one cycle when result is ready).
  * `oc_busy`: busy signal (high while the GCD is being calculated).

<!-- Add image with the block diagram -->
<!-- ![Block Diagram](imgs/block_gcd.svg) -->
<img src="imgs/block_gcd.svg" alt="Block Diagram" width="500"/>
Figure 1: Block Diagram of the GCD Processor

<!-- Add image with the timing diagram -->
<!-- ![Timing Diagram](imgs/time_diagram_gcd.svg) -->
<img src="imgs/time_diagram_gcd.svg" alt="Timing Diagram" width="500"/>
Figure 2: Timing Diagram of the GCD Processor

## 3. Lab Procedure

### Step 1: Describe the System’s Behavior

* Draw the **state diagram** or **ASM (Algorithmic State Machine) chart** for the controller.
* Clearly identify:

  * Initialization state.
  * States for comparisons (`Rx > Ry`, `Rx < Ry`, `Rx == Ry`).
  * States for updating registers (`Rx ← Rx – Ry`, `Ry ← Ry – Rx`).
  * Final state where the result is available.

### Step 2: Datapath Design

* Identify required registers.
* Define arithmetic operations.
* Include comparators.
* Draw the datapath block diagram.

### Step 3: Controller Design

* Define the FSM that controls the datapath.
* Specify the control signals for the registers and subtractor.
* Define the status signals (e.g., `Rx > Ry`, `Rx == Ry`).
* Write both a **structural FSM** and a **behavioral FSM** description.

### Step 4: Coding in SystemVerilog

* Use the provided skeleton files in `/src`:

  * `gcd.sv`: top module.
  * `gcd_dp.sv`: datapath module.
* Implement the datapath and the controller inside these files.

### Step 5: Functional Verification

* Use the provided testbench `/tsb/gcf_tsb.sv`.
* Create a Vivado project inside the `/vivado` folder.
* Add RTL sources and testbenches.
* The testbench automatically generates random test vectors and checks correctness.
* Run simulations and ensure **zero errors**.

### Step 6: Synthesis and Timing

* Use the constraint file `/synthesis/FCD.xdc`.
* Add constraints to the Vivado project.
* Perform synthesis and analyze timing.

## 4. Project Organization

Use the following folder structure:

```
LAB2/
 ├── src        # RTL source files
 ├── tsb        # Testbenches and verification
 ├── synthesis  # Constraints and synthesis setup
 ├── docs       # Documentation
 └── vivado     # Vivado project
```

## 5. Deliverables

At the end of the lab, you must compress the entire `LAB2` folder into a `.zip` file and upload it to PoliformaT.
