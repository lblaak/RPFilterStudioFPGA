This repository contains a Vivado project used to generate FPGA bitstreams for the **Red Pitaya PRO Z7020 Gen 2**.

## Getting Started

### 1. Clone the Repository

Clone the repository to your local machine:

```bash
git clone https://github.com/lblaak/RPFilterStudioFPGA.git
```

### 2. Open the Vivado Project

1. Launch **Vivado** (tested with version 2025.2).
2. Navigate to the `workspace` folder.
3. Open the `.xpr` project file.

## Generating FPGA Bitstreams

Follow the steps below to generate a `.bin` file that can be used to program the Red Pitaya FPGA.

### 1. Open the Block Design

1. Open the Vivado project.
2. Navigate to **IP Integrator → Open Block Design**.
3. Open `biquad_gen2.bd`.

### 2. Generate the Bitstream

1. Navigate to **Program and Debug** in the Flow Navigator.
2. Click **Generate Bitstream**.
3. Wait for Vivado to complete the implementation and bitstream generation.

This generates the following file:

```text
biquad_gen2_wrapper.bit
```

### 3. Convert the Bitstream to a Binary File

The generated `.bit` file must be converted into a `.bin` file before it can be used to program the FPGA.

Open a command prompt and navigate to the implementation directory:

```cmd
cd <Installation Directory>\rp_gen2_filter_studio\workspace\rp_gen2_filter_studio.runs\impl_
```

Convert the `.bit` file to a `.bin` file:
```cmd
echo all:{ biquad_gen2_wrapper.bit } > biquad_gen2.bif
bootgen -image biquad_gen2.bif -arch zynq -process_bitstream bin -o biquad_gen2.bin -w
```

After successful execution, the following file will be generated:

```text
biquad_gen2.bin
```

### 4. Program the FPGA

The generated `.bin` file can now be used to program the FPGA of the Red Pitaya.

There are two ways to load the bitstream:

- **Red Pitaya software (Recommended):** Use the provided software interface to upload and program the FPGA.
- **SSH connection:** Use the `fpgautil` command to load the binary file directly through an SSH connection.

## Editing and Adding Project Files

When modifying the project or adding new source files, keep the following guidelines in mind:

- **Do not copy files locally:** When adding sources in through Vivado, make sure to uncheck the *Copy sources into project* option.
- **Maintain the folder structure:** Place new files in the appropriate directories according to the existing project structure.
  - `rtl`: contains verilog/VHDL files
  - `sdc`: board constraint files
  - `bd`: block designs.
