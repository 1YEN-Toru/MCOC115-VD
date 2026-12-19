--------
# MCOC115-VD<!-- Moscovium series MCU project for Xilinx Vivado -->
- This is Moscovium series MCU project for Digilent Cmod A7 FPGA board.

![cmod_a7](img/a266_cmoda7.jpg)

- Xilinx Vivado (v2024.2) project
	- Target: Xilinx Artix-7 family XC7A35T FPGA chip on the Cmod A7 FPGA board
- MCOC: Moscovium (Mc) On Chip
	- 115 is the atomic number of Mc (Moscovium).
	- 117 for Ts (Tennessine), 113 for Nh (Nihonium).
	- 062 for Sm (Samarium), 060 for Nd (Neodymium).

## Moscovium series
- Moscovium is an [original 16 bit CPU core](https://hello.world.coocan.jp/ARDUINO15/arduino15_3.html).

![Moscovium](img/a153_cpublk.png)

- More options for the [Moscovium series](https://hello.world.coocan.jp/ARDUINO15/a153_instset.html#LINEUP) here:

1. Tennessine
	- 8 bit data path
2. Moscovium-BS
	- 16 bit data path
	- [Blockly Slim](https://hello.world.coocan.jp/ARDUINO33/arduino33_3.html#MCBS)
3. Moscovium
	- 16 bit data path
4. Moscovium-SS
	- 16 bit data path * 2
	- [Super Scalar](https://hello.world.coocan.jp/ARDUINO/rindex.html#RI_SPRSCL)
5. Nihonium
	- 32 bit data path
6. Nihonium-PI
	- 32 bit data path
	- [Pipeline](https://hello.world.coocan.jp/ARDUINO38/arduino38_6.html#NHPI)
7. Nihonium-SS
	- 32 bit data path * 2
	- [Super Scalar](https://hello.world.coocan.jp/ARDUINO20/arduino20_8.html#NHSS)

- The order listed above is roughly a trade-off between performance and size (LUTs).
	- Lower performance takes smaller size.
	- Higher performance takes larger size.
- Moscovium series CPU cores are scalable from 8 ~ 32 bit data paths.
	- They share the same instruction code.
	- They are upward or downward compatible instruction sets, each other.
- SMP and AMP dual core CPU edition available.
	- [SMP](https://hello.world.coocan.jp/ARDUINO17/arduino17_1.html) (Symmetric Multi-Processing)
	- [AMP](https://hello.world.coocan.jp/ARDUINO29/arduino29_6.html) (Asymmetric Multi-Processing)
	- Moscovium / Moscovium-SS / Nihonium / Nihonium-PI / Nihonium-SS can be selected as SMP, and AMP main CPU.
	- Moscovium / Tennessine can be selected as AMP sub CPU.
- SMP poly-core CPU edition available.
	- [Poly-core](https://hello.world.coocan.jp/ARDUINO33/arduino33_5.html) (The poly-core CPU is the same meaning as multi-core CPU.)
	- Moscovium-BS / Tennessine / Samarium can be selected.
	- Even number cores from 4(tetra) cores up to 14(tetradeca) cores.
	- The number of cores is limited by the capacity of the FPGA chip and ability of the Vivado.

## Development of software
- Moscovium series MCU can be developed using Blockly and assembler.

	- Moscovium macro assembler: [asm_mcvm.olv](asm/asm_mcvm.olv)
		- A script of [Olive+](https://hello.world.coocan.jp/VA008835/OLIVE+/Olive+.html).
			- You need install Olive+ on your Windows PC.
			- Olive+ can be download from [here](http://www.vector.co.jp/soft/winnt/art/se437034.html).

	- [Blockly for Moscovium](https://hello.world.coocan.jp/ARDUINO31/a316_blky2mcvm.html#MANTOP)
		- Block base visual programming environment.<br>
		![blky](img/a316_blky_edit.png)
		- Build up blocks to control MCU.
		- Download program code in XML format, and translate it to Moscovium assembler source list.

	- Blockly.XML to Moscovium.ASM translator: [blky2mcvm.olv](blky/blky2mcvm.olv)
		- A script of [Olive+](https://hello.world.coocan.jp/VA008835/OLIVE+/Olive+.html).
			- You need install Olive+ on your Windows PC.
			- Olive+ can be download from [here](http://www.vector.co.jp/soft/winnt/art/se437034.html).

## Samarium series
- Samarium is an [original 16 bit ultra-small CPU core](https://hello.world.coocan.jp/ARDUINO38/arduino38_9.html).
- Neodymium ([original 32 bit very-small CPU core](https://hello.world.coocan.jp/ARDUINO41/arduino41_7.html)), a 32 bit edition of Samarium is also available.

![Samarium](img/a391_cpublk.png)

1. [Samarium](https://hello.world.coocan.jp/ARDUINO39/arduino39_1.html#HWDSGN)
	- 16 bit data path
	- [Stack machine](https://hello.world.coocan.jp/ARDUINO38/arduino38_9.html#STKMACH)
	- About 450\[LUT6\] / 90\[FF\] by Xilinx Vivado and Artix-7 family XC7A35T FPGA

2. [Neodymium](https://hello.world.coocan.jp/ARDUINO41/arduino41_7.html#NDYMBLK)
	- 32 bit data path
	- Stack machine
	- About 800\[LUT6\] / 160\[FF\] by Xilinx Vivado and Artix-7 family XC7A35T FPGA
	- Neodymium share the same instruction code as Samarium.
		- They are downward compatible instruction sets.

- Samarium series MCU can be developed using Blockly and assembler.

	- Samarium assembler: [asm_sama.olv](asm/asm_sama.olv)
		- A script of [Olive+](https://hello.world.coocan.jp/VA008835/OLIVE+/Olive+.html).
			- You need install Olive+ on your Windows PC.
			- Olive+ can be download from [here](http://www.vector.co.jp/soft/winnt/art/se437034.html).
		- [Assembler manual](https://hello.world.coocan.jp/ARDUINO38/a389_instset.html#ASM)

	- [Blockly for Samarium](https://hello.world.coocan.jp/ARDUINO39/arduino39_6.html#BLKY4SAMA)
		- Block base visual programming environment.<br>
		![blky4sama](img/a396_blky4sama.png)
		- Build up blocks to control MCU.
		- Download program code in XML format, and translate it to Samarium assembler source list.
		- Blockly.XML to Samarium.ASM translator: [blky2sama.olv](blky/blky2sama.olv)
			- A script of [Olive+](https://hello.world.coocan.jp/VA008835/OLIVE+/Olive+.html).
			- You need install Olive+ on your Windows PC.
			- Olive+ can be download from [here](http://www.vector.co.jp/soft/winnt/art/se437034.html).
		- With peephole optimizer: [blky2sama_optimz.olv](blky/blky2sama_optimz.olv)
			- By [adopting optimizer](https://hello.world.coocan.jp/ARDUINO41/arduino41_6.html#COMPARE),
				- Execution speed about 16% faster.
				- Object code size about 14% smaller.

--------
# Directories and Files

- Documents
	- README.md
		- This article.
	- img/
		- Images
- Software development tools
	- asm/
		- Moscovium assembler
			- Macro assembler script and sample sources
		- Samarium assembler
			- Assembler script
	- blky/
		- Blockly for Moscovium
			- Blockly.XML to Moscovium.ASM translator script and sample sources
		- Blockly for Samarium
			- Blockly.XML to Samarium.ASM translator script
- Xilinx Vivado's project
	- ip/
		- IP units
	- mcu/
		- Common RTL modules
	- sim/
		- Test bench for logic simulation
	- top/
		- Top level definition modules
	- MCOC115.srcs/
		- Other sources
	- MCOC115.xpr
		- Vivado project file template for Moscovium series MCU

--------
# IP Units
- See [MCU edition table](https://hello.world.coocan.jp/ARDUINO27/a274_edition.png) first.

- All links point to Japanese pages.

## CPU core
- [Moscovium](https://hello.world.coocan.jp/ARDUINO/rindex.html#RI_MCVM)
	- Original 16 bit CPU core
- [Nihonium](https://hello.world.coocan.jp/ARDUINO20/arduino20_4.html)
	- Original 32 bit CPU core
- [Tennessine](https://hello.world.coocan.jp/ARDUINO26/arduino26_3.html#TNSNDSGN)
	- Original 8 bit CPU core
- [Moscovium-BS](https://hello.world.coocan.jp/ARDUINO33/arduino33_3.html)
	- Original 16 bit CPU core
	- [Blockly Slim](https://hello.world.coocan.jp/ARDUINO33/arduino33_3.html#MCBS) edition
- [Moscovium-SS](https://hello.world.coocan.jp/ARDUINO21/arduino21_3.html#CPUMTRX)
	- Original 16 bit CPU core
	- [Super Scalar](https://hello.world.coocan.jp/ARDUINO/rindex.html#RI_SPRSCL) edition
- [Nihonium-PI](https://hello.world.coocan.jp/ARDUINO38/arduino38_6.html#NHPI)
	- Original 32 bit CPU core
	- [Pipeline](https://hello.world.coocan.jp/ARDUINO38/arduino38_6.html#NHPI) edition
- [Nihonium-SS](https://hello.world.coocan.jp/ARDUINO20/arduino20_8.html#NHSS)
	- Original 32 bit CPU core
	- [Super Scalar](https://hello.world.coocan.jp/ARDUINO20/arduino20_8.html#NHSS) edition
- [Samarium](https://hello.world.coocan.jp/ARDUINO38/arduino38_9.html)
	- Original 16 bit ultra-small CPU core
	- [Stack machine](https://hello.world.coocan.jp/ARDUINO38/arduino38_9.html#STKMACH)
- [Neodymium](https://hello.world.coocan.jp/ARDUINO41/arduino41_7.html)
	- Original 32 bit very-small CPU core
	- Stack machine

## Co-processor
- [MULC16](https://hello.world.coocan.jp/ARDUINO16/arduino16_2.html#FLSHMUL)
	- Multiply co-processor
		- for Moscovium / Moscovium-BS / Moscovium-SS / Samarium
	- 16 * 16 = 32 bit multiply, signed and unsigned
- [DIVC16](https://hello.world.coocan.jp/ARDUINO33/arduino33_4.html#DIVC16)
	- Divide co-processor
		- Step divider
		- for Moscovium-BS / Samarium
	- 16 / 16 = 16 ... 16 bit divide, signed and unsigned
- [DIVC32](https://hello.world.coocan.jp/ARDUINO16/arduino16_3.html#HYBDIV)
	- Divide co-processor
		- High speed hybrid (flush * step) divider
		- for Moscovium / Moscovium-SS
	- 16 / 16 = 16 ... 16 bit divide, signed and unsigned
	- 32 / 32 = 32 ... 32 bit divide, signed and unsigned
- [H-FPU](https://hello.world.coocan.jp/ARDUINO16/arduino16_5.html)
	- 16 bit Half precision Floating Point Unit (FPU)
		- for Moscovium / Moscovium-BS / Moscovium-SS / Nihonium / Nihonium-SS / Samarium
- [S-FPU](https://hello.world.coocan.jp/ARDUINO24/arduino24_5.html)
	- 32 bit Single precision Floating Point Unit (FPU)
		- for Nihonium / Nihonium-SS / Neodymium

## System units
- [SYSCA7](https://hello.world.coocan.jp/ARDUINO27/arduino27_3.html#SYSCA7)
	- System controller
- [BUSC2040DL](https://hello.world.coocan.jp/ARDUINO17/arduino17_1.html#DUALBUSC)
	- Bus state controller
	- 16 / 24 bit address area
	- 16 / 32 bit data bus
	- Dual core ready
- [INTC322DVL](https://hello.world.coocan.jp/ARDUINO23/arduino23_2.html#INTC322DVL)
	- Interrupt controller
	- Vector interrupt
	- 4 level interrupt
	- Dual core ready
- [POLYC144](https://hello.world.coocan.jp/ARDUINO33/arduino33_7.html#POLYC144)
	- Poly-core controller up to 14 cores
	- Inter CPU interrupt
	- Semaphore 4 channels with interrupt request

## Timer units
- [SYSTIM](https://hello.world.coocan.jp/ARDUINO15/arduino15_7.html#SYSTIM)
	- System timer unit
	- Millisecond, microsecond and clock counter
- [TIM162](https://hello.world.coocan.jp/ARDUINO15/arduino15_a.html#TIM16)
	- General purpose 16 bit timer unit
	- 16 bit timer counter
	- 16 bit prescaler
	- 2 PWM output
- [TIMLED5](https://hello.world.coocan.jp/ARDUINO27/arduino27_3.html#TIMLED5)
	- LED PWM timer unit
	- 5 PWM output, duty resolution 0 ~ 255
- [RTC400S](https://hello.world.coocan.jp/ARDUINO36/arduino36_4.html#RTC400S)
	- Real time clock unit
	- Full 400 years of leap year support
	- Synchronized clock edition

## Communication units
- [UART8N1](https://hello.world.coocan.jp/ARDUINO15/arduino15_7.html#UART8N1)
	- UART unit
	- Format: 8N1 (8 bit data, no parity, 1 stop bit)
	- [Communication speed detection](https://hello.world.coocan.jp/ARDUINO18/arduino18_8.html)
	- Receive data buffer: 64 byte [FIFO](https://hello.world.coocan.jp/ARDUINO27/arduino27_6.html)
- [STWSER](https://hello.world.coocan.jp/ARDUINO17/arduino17_5.html#STWSER)
	- Synchronous two wire serial unit (I2C)
	- Communication speed: up to 400 kHz (Fast mode)
	- Master and slave communication
- [SPIBUS](https://hello.world.coocan.jp/ARDUINO39/arduino39_8.html#SPIBUS)
	- SPI (Serial Peripheral Interface) slave and memory bus bridge unit
	- Can access internal memory and I/O units without CPU support
		- Word size access, 16 bit (64 KB) address space
	- 1 SPI slave port (SPI_MODE0) with 4 wire (SCK, MOSI, MISO, SS)
- [WFORM1R1T](https://hello.world.coocan.jp/ARDUINO40/arduino40_8.html#WFORM1R1T)
	- Waveform Receiver Transmitter unit
	- Port level: OPEN / CAPT / LOW / HIGH
		- Normal I/O port: LOW / HIGH
		- Open drain port: LOW / OPEN
		- Input port: OPEN / CAPT
		- Using as bi-directional port is also applicable
	- 6 bit duration counter with 8 bit prescaler
	- Can generate clock signal up to frequency of fcpu/2 

## I/O units
- [PORT8I8O](https://hello.world.coocan.jp/ARDUINO15/arduino15_7.html#PORT8I8O)
	- General purpose I/O port unit
- [IOMEM16](https://hello.world.coocan.jp/ARDUINO24/arduino24_9.html#IOMEM16)
	- 16 byte I/O memory (RAM) unit
- [SEMPH5R9U](https://hello.world.coocan.jp/ARDUINO17/arduino17_2.html#SEMPH5R12U)
	- Semaphore unit
	- Hardware RAM semaphore * 5 channel
	- User semaphore * 12 channel
- [ICFF16](https://hello.world.coocan.jp/ARDUINO17/arduino17_3.html#ICFF16)
	- Intercommunication FIFO unit
	- Transfer data buffer: 16 bit * 64 word * 2 direction [FIFO](https://hello.world.coocan.jp/ARDUINO27/arduino27_6.html)
- [FONTJP](https://hello.world.coocan.jp/ARDUINO18/arduino18_4.html#FONTJP)
	- Japanese font unit
	- Font [ROM data](https://hello.world.coocan.jp/ARDUINO18/arduino18_4.html#MISAKI)
- [UNISJI](https://hello.world.coocan.jp/ARDUINO22/arduino22_1.html#UNISJI)
	- Unicode and S-JIS conversion unit
	- Conversion table [ROM data](https://hello.world.coocan.jp/ARDUINO21/arduino21_a.html#LUTMIF)
- [DISTUS](https://hello.world.coocan.jp/ARDUINO22/arduino22_4.html#DISTUS)
	- Distance measuring by ultrasonic sensor unit
- [ADCX122](https://hello.world.coocan.jp/ARDUINO28/arduino28_8.html#ADCX122)
	- 12 bit SAR A/D converter unit
	- Xilinx Artix-7 XADC hard macro
- [DAC121](https://hello.world.coocan.jp/ARDUINO24/arduino24_2.html#DAC121)
	- 12 bit delta-sigma D/A converter unit
- [CAM7670](https://hello.world.coocan.jp/ARDUINO30/arduino30_7.html#CAM7670)
	- OV7670 camera I/F unit
	- VGA size (640 * 480 [dot])
	- RGB222 pixel format (64 colors)
- [STFT61](https://hello.world.coocan.jp/ARDUINO33/arduino33_1.html#STFT61)
	- SPI-TFT (ST7735R) controller unit
	- I/O port for software SPI * 6
		- SS, SCLK, MOSI, MISO
		- Reset, Strobe, etc.
	- PWM output for back light LED * 1
		- Tpwm=192 * 255 / fcpu
- [TRNG32](https://hello.world.coocan.jp/ARDUINO34/arduino34_7.html#TRNG32)
	- 32 bit true random number generator unit
		- trngrand = <physical_noise> ^ LFSR (x<sup>32</sup> + x<sup>22</sup> + x<sup>2</sup> + x<sup>1</sup> + 1)
	- SSCG (Spread Spectrum Clock Generator) method
	- Approximately 160 cycles for 32 bit true random number (5 [cycle/bit])
	- True random LCG (Linear Congruential Generators) register available
		- trngtlcg = trngtrand ^ LCG
		- LCG = LCG * 1_103_515_245 + 12_345
- [SNDG1PB](https://hello.world.coocan.jp/ARDUINO36/arduino36_1.html#SNDG1PB)
	- Passive buzzer sound generator unit
	- 50 % duty PWM output for passive buzzer driving
	- Musical scale corresponding to "A,A#,B,C,C#,D,D#,E,F,F#,G,G#"
	- Octave range 0~8, "A" sound of octave 4 is frequency of 440 Hz
	- Resolution of note's length is 128th note
	- Whole note's length can be set up to 8 seconds

## Memory units
- [ROM](https://hello.world.coocan.jp/ARDUINO27/arduino27_8.html#ROM)
	- Instruction ROM unit
	- Boot loader ROM included
- [I-RAM](https://hello.world.coocan.jp/ARDUINO27/arduino27_8.html#IRAM)
	- Instruction RAM unit
- [RAM](https://hello.world.coocan.jp/ARDUINO27/arduino27_8.html#MAINMEM)
	- Main memory (RAM) unit
- [E-RAM](https://hello.world.coocan.jp/ARDUINO28/arduino28_2.html#CA7MMAP)
	- Extended memory (RAM) unit
	- Over 64 KB RAM in 24 bit extended address area
- [SRAM512K](https://hello.world.coocan.jp/ARDUINO28/arduino28_6.html#SRAMC512K)
	- External SRAM chip I/F unit
	- 512 KB, 8 bit SRAM on the Cmod A7 board

--------
# Configure MCU
- The following shows how to build an MCU from a project template \(MCOC115.xpr\).

1. Select the desired model name.
	- See [MCU edition table](https://hello.world.coocan.jp/ARDUINO27/a274_edition.png).
	- Decide a model name.
		- eg) mcoc115ac0408, etc.
2. Open a project template "MCOC115.xpr" by Xilinx Vivado.
3. See "Sources => Non-module Files".
	- eg) Select "mcoc115ac0408.vh".
4. "Right click => Set Global Include"
	- eg) "mcoc115ac0408.vh" shows a globe icon.
5. "Right click => Clear Global Include"
	- eg) When the globe icon is displayed other than "mcoc115ac0408.vh".
6. "Right click => Set as top"
	- eg) If mcoc115ca0408 does not have a top module icon.
7. Done.
	- "Run Simulation"
	- "Generate Bitstream"
	- and so on.

--------
# Download
- Select "<>Code => Local => Download ZIP".

- Unzip down loaded file.

--------
# Documents
- You can see documentation in Japanese from links below.

1. [Moscovium series MCU](https://hello.world.coocan.jp/ARDUINO15/a153_instset.html#LINEUP)
	- [MCU model naming rule](https://hello.world.coocan.jp/ARDUINO15/arduino15_6.html#MCOC)
	- [Select Moscovium MCU model name](https://hello.world.coocan.jp/ARDUINO27/arduino27_4.html#PROJ)
	- [Assemble program code and configure instruction ROM](https://hello.world.coocan.jp/ARDUINO27/arduino27_4.html#ASSEMBLE)
	- [Simulation](https://hello.world.coocan.jp/ARDUINO27/arduino27_4.html#SIMULATION)
	- [Burn \(configure\) to FPGA board](https://hello.world.coocan.jp/ARDUINO27/arduino27_4.html#BURNFPGA)
	- [FPGA board pin assignment](https://hello.world.coocan.jp/ARDUINO27/a274_mcoc115.html#PINTOP)
	- [I/O register map](https://hello.world.coocan.jp/ARDUINO15/a157_iounit.html)
	- [Blockly for Moscovium manual](https://hello.world.coocan.jp/ARDUINO31/a316_blky2mcvm.html#MANTOP)
		- [Blockly.XML to Moscovium.ASM translator](https://hello.world.coocan.jp/ARDUINO31/a316_blky2mcvm.html#TRANS)
	- [Moscovium macro assembler manual](https://hello.world.coocan.jp/ARDUINO15/a153_assembler.html#ASM)
		- [Moscovium instruction set manual](https://hello.world.coocan.jp/ARDUINO15/a153_instset.html#MANTOP)
		- [Nihonium instruction set manual](https://hello.world.coocan.jp/ARDUINO20/a204_instset.html#MANTOP)
		- [Tennessine instruction set manual](https://hello.world.coocan.jp/ARDUINO26/a263_instset.html#MANTOP)
	- [Blockly for Samarium manual](https://hello.world.coocan.jp/ARDUINO39/arduino39_6.html#BLKY4SAMA)
		- [Blockly.XML to Samarium.ASM translator](https://hello.world.coocan.jp/ARDUINO39/arduino39_6.html#PROG)
	- [Samarium assembler manual](https://hello.world.coocan.jp/ARDUINO38/a389_instset.html#ASM)
		- [Samarium instruction set manual](https://hello.world.coocan.jp/ARDUINO38/a389_instset.html#MANTOP)
2. FPGA board
	- [Digilent Cmod A7](https://digilent.com/reference/programmable-logic/cmod-a7/start)
	- [Xilinx Artix-7 family XC7A35T](https://www.xilinx.com/products/silicon-devices/fpga/artix-7.html)
	- [Xilinx Vivado](https://www.xilinx.com/products/design-tools/vivado.html)

--------
# Disclaimer
>[!CAUTION]
> All data in this repository are unsupported and unguaranteed.
>
> Use at your own risk.

--------
![1YEN Toru](img/1YEN_sign.png)
