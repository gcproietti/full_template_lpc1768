# full_template_lpc1768
A comprehensive firmware template for the **NXP LPC1768** (Cortex-M3), specifically designed for the **LandTiger** emulator and hardware. This repository provides a modular abstraction layer for peripherals and a dedicated environment for high-performance ARM Assembly routines.

---

## 📂 Project Structure

The project follows a modular design to separate low-level hardware configuration from high-level algorithmic logic:

* **`sample.c`**: The main entry point. Orchestrates system initialization, power management, and the primary execution loop.
* **`led/`**: Driver for the 8-bit LED array control.
* **`button_EXINT/`**: External interrupt management for the physical push-buttons.
* **`joystick/`**: Digital joystick input handling (Up, Down, Left, Right, Select).
* **`RIT/`**: Repetitive Interrupt Timer used for software debouncing logic.
* **`timer/`**: General-purpose timer configuration (Timer0-Timer3).
* **`ASM_Utils/`**: Optimized Assembly routines for sorting, prime number extraction, and string manipulation.

---

## ⚙️ Hardware Configuration

The template is pre-configured with the following default settings in `sample.c`:

### 1. Timing & Debouncing

* **RIT**: Initialized at **50ms** (`0x004C4B40` ticks at 100MHz/4) to provide robust debouncing for buttons and joystick inputs.
* **Timer0**: Configured to trigger an interrupt and reset every **1 second**, ideal for implementing heartbeats or periodic data processing.

### 2. Power Management

The template implements low-power best practices. The CPU is configured to enter **power-down mode** while idling, waking up only to handle interrupts:

```c
LPC_SC->PCON |= 0x1;       /* power-down mode */
while (1) {
    __ASM("wfi");          /* Wait For Interrupt */
}

```

---

## ⚡ Assembly Utility Functions

The repository includes (or is prepared for) several **ARM Unified Assembler Language (UAL)** functions designed for common exam tasks:

* **`asm_sorting`**: Optimized Bubble Sort or Selection Sort for integer arrays.
* **`asm_prime_check`**: Routine to identify prime numbers within a memory buffer.
* **`asm_string_filter`**: Functions to extract specific elements (numeric, uppercase, etc.) from character strings.

All assembly routines follow the **AAPCS** (ARM Architecture Procedure Call Standard), ensuring that registers `R4-R11` are preserved and `R0-R3` are used for parameters/return values.

---

## 🚀 How to Use

1. **Clone the Repo**:
```bash
git clone https://github.com/your-username/LPC1768-Template.git

```


2. **Open in Keil uVision5**: Load the `.uvprojx` project file.
3. **Implement Logic**: Use the peripheral callbacks in the `IRQ_Handlers` to trigger your assembly routines.
4. **Build**: Press `F7` to compile.
5. **Debug**: Use the LandTiger Emulator or a ULINK2 debugger to flash the board.

---
