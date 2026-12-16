This repository contains a Vivado project to compile bitfiles used for the Red Pitaya PRO Z7020 Gen 2.
To use the project:
1) Clone the repository to a local device using "git clone https://github.com/lblaak/RPFilterStudioFPGA.git"
2) Open the .xpr file in the workspace folder using Vivado
Generating bitfiles:
1) Open the project
2) Under IP Integrator: Open Block Design: "biquad_gen2.bd"
3) Building: Under Program and Debug: Generate Bitstream. This generates a .bit file. This file needs to be converted to a .bin file.
4) Using a command prompt, go to the following directory "cd <Installation Directory>\rp_gen2_filter_studio\workspace\rp_gen2_filter_studio.runs\impl_"
5) To generate the .bin file use: "echo all:{ biquad_gen2_wrapper.bit } > biquad_gen2.bif
bootgen -image biquad_gen2.bif -arch zynq -process_bitstream bin -o biquad_gen2.bin -w"
6) Done! The generated .bin file can now be used to program the FPGA of the Red Pitaya using either the software (Recommended) or using the fpgautil command via an SSH connection.
Editing/Adding files to the project:
-	When adding sources, make sure to uncheck the copy locally option in Vivado
-	Use the folder structure to add files
