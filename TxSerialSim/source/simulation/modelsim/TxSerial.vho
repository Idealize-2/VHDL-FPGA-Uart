-- Copyright (C) 2017  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 17.1.0 Build 590 10/25/2017 SJ Lite Edition"

-- DATE "11/04/2025 23:07:56"

-- 
-- Device: Altera 10M50DAF484C6GES Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	hard_block IS
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic
	);
END hard_block;

-- Design Ports Information
-- ~ALTERA_TMS~	=>  Location: PIN_H2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TCK~	=>  Location: PIN_G2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDI~	=>  Location: PIN_L4,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDO~	=>  Location: PIN_M5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_CONFIG_SEL~	=>  Location: PIN_H10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_nCONFIG~	=>  Location: PIN_H9,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_nSTATUS~	=>  Location: PIN_G9,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_CONF_DONE~	=>  Location: PIN_F8,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default


ARCHITECTURE structure OF hard_block IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL \~ALTERA_TMS~~padout\ : std_logic;
SIGNAL \~ALTERA_TCK~~padout\ : std_logic;
SIGNAL \~ALTERA_TDI~~padout\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~padout\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~padout\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~padout\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~padout\ : std_logic;
SIGNAL \~ALTERA_TMS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TCK~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TDI~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~ibuf_o\ : std_logic;

BEGIN

ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
END structure;


LIBRARY ALTERA;
LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	TxSerial IS
    PORT (
	RstB : IN std_logic;
	Clk : IN std_logic;
	TxFfEmpty : IN std_logic;
	TxFfRdData : IN std_logic_vector(7 DOWNTO 0);
	TxFfRdEn : BUFFER std_logic;
	SerDataOut : BUFFER std_logic
	);
END TxSerial;

-- Design Ports Information
-- TxFfRdEn	=>  Location: PIN_B8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SerDataOut	=>  Location: PIN_D12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- RstB	=>  Location: PIN_B10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Clk	=>  Location: PIN_M8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfEmpty	=>  Location: PIN_A9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[0]	=>  Location: PIN_C11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[1]	=>  Location: PIN_A7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[2]	=>  Location: PIN_B11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[3]	=>  Location: PIN_H12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[4]	=>  Location: PIN_J11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[5]	=>  Location: PIN_A10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[6]	=>  Location: PIN_C10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[7]	=>  Location: PIN_B12,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF TxSerial IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_RstB : std_logic;
SIGNAL ww_Clk : std_logic;
SIGNAL ww_TxFfEmpty : std_logic;
SIGNAL ww_TxFfRdData : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_TxFfRdEn : std_logic;
SIGNAL ww_SerDataOut : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC1~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC2~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \Clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_UNVM~~busy\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC1~~eoc\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC2~~eoc\ : std_logic;
SIGNAL \TxFfRdEn~output_o\ : std_logic;
SIGNAL \SerDataOut~output_o\ : std_logic;
SIGNAL \Clk~input_o\ : std_logic;
SIGNAL \Clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \RstB~input_o\ : std_logic;
SIGNAL \rTxFfRdEn~1_combout\ : std_logic;
SIGNAL \Selector2~0_combout\ : std_logic;
SIGNAL \rState.stWtData~q\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \rDataCnt~3_combout\ : std_logic;
SIGNAL \rBuadCnt[0]~10_combout\ : std_logic;
SIGNAL \~GND~combout\ : std_logic;
SIGNAL \rBuadCnt[1]~12_combout\ : std_logic;
SIGNAL \rBuadCnt[0]~11\ : std_logic;
SIGNAL \rBuadCnt[1]~13_combout\ : std_logic;
SIGNAL \rBuadCnt[1]~14\ : std_logic;
SIGNAL \rBuadCnt[2]~15_combout\ : std_logic;
SIGNAL \rBuadCnt[2]~16\ : std_logic;
SIGNAL \rBuadCnt[3]~17_combout\ : std_logic;
SIGNAL \rBuadCnt[3]~18\ : std_logic;
SIGNAL \rBuadCnt[4]~19_combout\ : std_logic;
SIGNAL \rBuadCnt[4]~20\ : std_logic;
SIGNAL \rBuadCnt[5]~21_combout\ : std_logic;
SIGNAL \rBuadCnt[5]~22\ : std_logic;
SIGNAL \rBuadCnt[6]~23_combout\ : std_logic;
SIGNAL \rBuadCnt[6]~24\ : std_logic;
SIGNAL \rBuadCnt[7]~25_combout\ : std_logic;
SIGNAL \rBuadCnt[7]~26\ : std_logic;
SIGNAL \rBuadCnt[8]~27_combout\ : std_logic;
SIGNAL \rBuadCnt[8]~28\ : std_logic;
SIGNAL \rBuadCnt[9]~29_combout\ : std_logic;
SIGNAL \Equal1~1_combout\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \Equal1~2_combout\ : std_logic;
SIGNAL \rBuadEnd~0_combout\ : std_logic;
SIGNAL \rBuadEnd~q\ : std_logic;
SIGNAL \rDataCnt[3]~1_combout\ : std_logic;
SIGNAL \rDataCnt[3]~2_combout\ : std_logic;
SIGNAL \rDataCnt~4_combout\ : std_logic;
SIGNAL \Add1~1_combout\ : std_logic;
SIGNAL \rDataCnt~5_combout\ : std_logic;
SIGNAL \u_rState~0_combout\ : std_logic;
SIGNAL \Add1~0_combout\ : std_logic;
SIGNAL \rDataCnt~0_combout\ : std_logic;
SIGNAL \Selector3~1_combout\ : std_logic;
SIGNAL \rState.stWtEnd~q\ : std_logic;
SIGNAL \TxFfEmpty~input_o\ : std_logic;
SIGNAL \rState~11_combout\ : std_logic;
SIGNAL \rState~12_combout\ : std_logic;
SIGNAL \rState.stIdle~q\ : std_logic;
SIGNAL \rState~10_combout\ : std_logic;
SIGNAL \rState.stRdReq~q\ : std_logic;
SIGNAL \rTxFfRdEn~0_combout\ : std_logic;
SIGNAL \TxFfRdData[1]~input_o\ : std_logic;
SIGNAL \TxFfRdData[3]~input_o\ : std_logic;
SIGNAL \TxFfRdData[4]~input_o\ : std_logic;
SIGNAL \TxFfRdData[7]~input_o\ : std_logic;
SIGNAL \rSerData~10_combout\ : std_logic;
SIGNAL \rSerData~1_combout\ : std_logic;
SIGNAL \TxFfRdData[6]~input_o\ : std_logic;
SIGNAL \rSerData~9_combout\ : std_logic;
SIGNAL \TxFfRdData[5]~input_o\ : std_logic;
SIGNAL \rSerData~8_combout\ : std_logic;
SIGNAL \rSerData~7_combout\ : std_logic;
SIGNAL \rSerData~6_combout\ : std_logic;
SIGNAL \TxFfRdData[2]~input_o\ : std_logic;
SIGNAL \rSerData~5_combout\ : std_logic;
SIGNAL \rSerData~4_combout\ : std_logic;
SIGNAL \TxFfRdData[0]~input_o\ : std_logic;
SIGNAL \rSerData~3_combout\ : std_logic;
SIGNAL \rSerData[0]~0_combout\ : std_logic;
SIGNAL \rSerData[0]~2_combout\ : std_logic;
SIGNAL rSerData : std_logic_vector(9 DOWNTO 0);
SIGNAL rBuadCnt : std_logic_vector(9 DOWNTO 0);
SIGNAL rTxFfRdEn : std_logic_vector(1 DOWNTO 0);
SIGNAL rDataCnt : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_RstB~input_o\ : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_RstB <= RstB;
ww_Clk <= Clk;
ww_TxFfEmpty <= TxFfEmpty;
ww_TxFfRdData <= TxFfRdData;
TxFfRdEn <= ww_TxFfRdEn;
SerDataOut <= ww_SerDataOut;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\~QUARTUS_CREATED_ADC1~_CHSEL_bus\ <= (\~GND~combout\ & \~GND~combout\ & \~GND~combout\ & \~GND~combout\ & \~GND~combout\);

\~QUARTUS_CREATED_ADC2~_CHSEL_bus\ <= (\~GND~combout\ & \~GND~combout\ & \~GND~combout\ & \~GND~combout\ & \~GND~combout\);

\Clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \Clk~input_o\);
\ALT_INV_RstB~input_o\ <= NOT \RstB~input_o\;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: IOOBUF_X46_Y54_N30
\TxFfRdEn~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => rTxFfRdEn(0),
	devoe => ww_devoe,
	o => \TxFfRdEn~output_o\);

-- Location: IOOBUF_X51_Y54_N2
\SerDataOut~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => rSerData(0),
	devoe => ww_devoe,
	o => \SerDataOut~output_o\);

-- Location: IOIBUF_X0_Y18_N15
\Clk~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Clk,
	o => \Clk~input_o\);

-- Location: CLKCTRL_G3
\Clk~inputclkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \Clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \Clk~inputclkctrl_outclk\);

-- Location: IOIBUF_X46_Y54_N8
\RstB~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_RstB,
	o => \RstB~input_o\);

-- Location: LCCOMB_X49_Y51_N4
\rTxFfRdEn~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rTxFfRdEn~1_combout\ = (\RstB~input_o\ & rTxFfRdEn(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datad => rTxFfRdEn(0),
	combout => \rTxFfRdEn~1_combout\);

-- Location: FF_X49_Y51_N5
\rTxFfRdEn[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rTxFfRdEn~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rTxFfRdEn(1));

-- Location: LCCOMB_X47_Y51_N18
\Selector2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Selector2~0_combout\ = (\rState.stRdReq~q\) # ((!rTxFfRdEn(1) & \rState.stWtData~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => rTxFfRdEn(1),
	datac => \rState.stWtData~q\,
	datad => \rState.stRdReq~q\,
	combout => \Selector2~0_combout\);

-- Location: FF_X47_Y51_N19
\rState.stWtData\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \Selector2~0_combout\,
	sclr => \ALT_INV_RstB~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rState.stWtData~q\);

-- Location: LCCOMB_X47_Y51_N6
\Selector3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = (\rState.stWtData~q\ & rTxFfRdEn(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rState.stWtData~q\,
	datac => rTxFfRdEn(1),
	combout => \Selector3~0_combout\);

-- Location: LCCOMB_X47_Y51_N14
\rDataCnt~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rDataCnt~3_combout\ = (\rState.stIdle~q\ & (!rDataCnt(0) & \RstB~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rState.stIdle~q\,
	datac => rDataCnt(0),
	datad => \RstB~input_o\,
	combout => \rDataCnt~3_combout\);

-- Location: LCCOMB_X46_Y51_N6
\rBuadCnt[0]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rBuadCnt[0]~10_combout\ = rBuadCnt(0) $ (VCC)
-- \rBuadCnt[0]~11\ = CARRY(rBuadCnt(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rBuadCnt(0),
	datad => VCC,
	combout => \rBuadCnt[0]~10_combout\,
	cout => \rBuadCnt[0]~11\);

-- Location: LCCOMB_X46_Y51_N4
\~GND\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \~GND~combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~GND~combout\);

-- Location: LCCOMB_X46_Y51_N26
\rBuadCnt[1]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rBuadCnt[1]~12_combout\ = ((\Equal1~2_combout\) # (!\rState.stWtEnd~q\)) # (!\RstB~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datab => \Equal1~2_combout\,
	datad => \rState.stWtEnd~q\,
	combout => \rBuadCnt[1]~12_combout\);

-- Location: FF_X46_Y51_N7
\rBuadCnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rBuadCnt[0]~10_combout\,
	asdata => \~GND~combout\,
	sload => \rBuadCnt[1]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rBuadCnt(0));

-- Location: LCCOMB_X46_Y51_N8
\rBuadCnt[1]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rBuadCnt[1]~13_combout\ = (rBuadCnt(1) & (\rBuadCnt[0]~11\ & VCC)) # (!rBuadCnt(1) & (!\rBuadCnt[0]~11\))
-- \rBuadCnt[1]~14\ = CARRY((!rBuadCnt(1) & !\rBuadCnt[0]~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rBuadCnt(1),
	datad => VCC,
	cin => \rBuadCnt[0]~11\,
	combout => \rBuadCnt[1]~13_combout\,
	cout => \rBuadCnt[1]~14\);

-- Location: FF_X46_Y51_N9
\rBuadCnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rBuadCnt[1]~13_combout\,
	asdata => VCC,
	sload => \rBuadCnt[1]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rBuadCnt(1));

-- Location: LCCOMB_X46_Y51_N10
\rBuadCnt[2]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rBuadCnt[2]~15_combout\ = (rBuadCnt(2) & ((GND) # (!\rBuadCnt[1]~14\))) # (!rBuadCnt(2) & (\rBuadCnt[1]~14\ $ (GND)))
-- \rBuadCnt[2]~16\ = CARRY((rBuadCnt(2)) # (!\rBuadCnt[1]~14\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rBuadCnt(2),
	datad => VCC,
	cin => \rBuadCnt[1]~14\,
	combout => \rBuadCnt[2]~15_combout\,
	cout => \rBuadCnt[2]~16\);

-- Location: FF_X46_Y51_N11
\rBuadCnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rBuadCnt[2]~15_combout\,
	asdata => \~GND~combout\,
	sload => \rBuadCnt[1]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rBuadCnt(2));

-- Location: LCCOMB_X46_Y51_N12
\rBuadCnt[3]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rBuadCnt[3]~17_combout\ = (rBuadCnt(3) & (\rBuadCnt[2]~16\ & VCC)) # (!rBuadCnt(3) & (!\rBuadCnt[2]~16\))
-- \rBuadCnt[3]~18\ = CARRY((!rBuadCnt(3) & !\rBuadCnt[2]~16\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rBuadCnt(3),
	datad => VCC,
	cin => \rBuadCnt[2]~16\,
	combout => \rBuadCnt[3]~17_combout\,
	cout => \rBuadCnt[3]~18\);

-- Location: FF_X46_Y51_N13
\rBuadCnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rBuadCnt[3]~17_combout\,
	asdata => \~GND~combout\,
	sload => \rBuadCnt[1]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rBuadCnt(3));

-- Location: LCCOMB_X46_Y51_N14
\rBuadCnt[4]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rBuadCnt[4]~19_combout\ = (rBuadCnt(4) & ((GND) # (!\rBuadCnt[3]~18\))) # (!rBuadCnt(4) & (\rBuadCnt[3]~18\ $ (GND)))
-- \rBuadCnt[4]~20\ = CARRY((rBuadCnt(4)) # (!\rBuadCnt[3]~18\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rBuadCnt(4),
	datad => VCC,
	cin => \rBuadCnt[3]~18\,
	combout => \rBuadCnt[4]~19_combout\,
	cout => \rBuadCnt[4]~20\);

-- Location: FF_X46_Y51_N15
\rBuadCnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rBuadCnt[4]~19_combout\,
	asdata => VCC,
	sload => \rBuadCnt[1]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rBuadCnt(4));

-- Location: LCCOMB_X46_Y51_N16
\rBuadCnt[5]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rBuadCnt[5]~21_combout\ = (rBuadCnt(5) & (\rBuadCnt[4]~20\ & VCC)) # (!rBuadCnt(5) & (!\rBuadCnt[4]~20\))
-- \rBuadCnt[5]~22\ = CARRY((!rBuadCnt(5) & !\rBuadCnt[4]~20\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rBuadCnt(5),
	datad => VCC,
	cin => \rBuadCnt[4]~20\,
	combout => \rBuadCnt[5]~21_combout\,
	cout => \rBuadCnt[5]~22\);

-- Location: FF_X46_Y51_N17
\rBuadCnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rBuadCnt[5]~21_combout\,
	asdata => VCC,
	sload => \rBuadCnt[1]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rBuadCnt(5));

-- Location: LCCOMB_X46_Y51_N18
\rBuadCnt[6]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rBuadCnt[6]~23_combout\ = (rBuadCnt(6) & ((GND) # (!\rBuadCnt[5]~22\))) # (!rBuadCnt(6) & (\rBuadCnt[5]~22\ $ (GND)))
-- \rBuadCnt[6]~24\ = CARRY((rBuadCnt(6)) # (!\rBuadCnt[5]~22\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rBuadCnt(6),
	datad => VCC,
	cin => \rBuadCnt[5]~22\,
	combout => \rBuadCnt[6]~23_combout\,
	cout => \rBuadCnt[6]~24\);

-- Location: FF_X46_Y51_N19
\rBuadCnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rBuadCnt[6]~23_combout\,
	asdata => \~GND~combout\,
	sload => \rBuadCnt[1]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rBuadCnt(6));

-- Location: LCCOMB_X46_Y51_N20
\rBuadCnt[7]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rBuadCnt[7]~25_combout\ = (rBuadCnt(7) & (\rBuadCnt[6]~24\ & VCC)) # (!rBuadCnt(7) & (!\rBuadCnt[6]~24\))
-- \rBuadCnt[7]~26\ = CARRY((!rBuadCnt(7) & !\rBuadCnt[6]~24\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rBuadCnt(7),
	datad => VCC,
	cin => \rBuadCnt[6]~24\,
	combout => \rBuadCnt[7]~25_combout\,
	cout => \rBuadCnt[7]~26\);

-- Location: FF_X46_Y51_N21
\rBuadCnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rBuadCnt[7]~25_combout\,
	asdata => VCC,
	sload => \rBuadCnt[1]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rBuadCnt(7));

-- Location: LCCOMB_X46_Y51_N22
\rBuadCnt[8]~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rBuadCnt[8]~27_combout\ = (rBuadCnt(8) & ((GND) # (!\rBuadCnt[7]~26\))) # (!rBuadCnt(8) & (\rBuadCnt[7]~26\ $ (GND)))
-- \rBuadCnt[8]~28\ = CARRY((rBuadCnt(8)) # (!\rBuadCnt[7]~26\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rBuadCnt(8),
	datad => VCC,
	cin => \rBuadCnt[7]~26\,
	combout => \rBuadCnt[8]~27_combout\,
	cout => \rBuadCnt[8]~28\);

-- Location: FF_X46_Y51_N23
\rBuadCnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rBuadCnt[8]~27_combout\,
	asdata => VCC,
	sload => \rBuadCnt[1]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rBuadCnt(8));

-- Location: LCCOMB_X46_Y51_N24
\rBuadCnt[9]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rBuadCnt[9]~29_combout\ = rBuadCnt(9) $ (!\rBuadCnt[8]~28\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rBuadCnt(9),
	cin => \rBuadCnt[8]~28\,
	combout => \rBuadCnt[9]~29_combout\);

-- Location: FF_X46_Y51_N25
\rBuadCnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rBuadCnt[9]~29_combout\,
	asdata => \~GND~combout\,
	sload => \rBuadCnt[1]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rBuadCnt(9));

-- Location: LCCOMB_X46_Y51_N2
\Equal1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~1_combout\ = (!rBuadCnt(6) & (!rBuadCnt(7) & (!rBuadCnt(4) & !rBuadCnt(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rBuadCnt(6),
	datab => rBuadCnt(7),
	datac => rBuadCnt(4),
	datad => rBuadCnt(5),
	combout => \Equal1~1_combout\);

-- Location: LCCOMB_X46_Y51_N0
\Equal1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = (rBuadCnt(0) & (!rBuadCnt(3) & (!rBuadCnt(1) & !rBuadCnt(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rBuadCnt(0),
	datab => rBuadCnt(3),
	datac => rBuadCnt(1),
	datad => rBuadCnt(2),
	combout => \Equal1~0_combout\);

-- Location: LCCOMB_X46_Y51_N28
\Equal1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal1~2_combout\ = (!rBuadCnt(9) & (\Equal1~1_combout\ & (!rBuadCnt(8) & \Equal1~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rBuadCnt(9),
	datab => \Equal1~1_combout\,
	datac => rBuadCnt(8),
	datad => \Equal1~0_combout\,
	combout => \Equal1~2_combout\);

-- Location: LCCOMB_X49_Y51_N8
\rBuadEnd~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rBuadEnd~0_combout\ = (\Equal1~2_combout\ & \RstB~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Equal1~2_combout\,
	datad => \RstB~input_o\,
	combout => \rBuadEnd~0_combout\);

-- Location: FF_X49_Y51_N9
rBuadEnd : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rBuadEnd~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rBuadEnd~q\);

-- Location: LCCOMB_X47_Y51_N10
\rDataCnt[3]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rDataCnt[3]~1_combout\ = \rState.stIdle~q\ $ (((\rBuadEnd~q\ & ((\rState.stWtData~q\) # (\rState.stWtEnd~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rState.stIdle~q\,
	datab => \rState.stWtData~q\,
	datac => \rState.stWtEnd~q\,
	datad => \rBuadEnd~q\,
	combout => \rDataCnt[3]~1_combout\);

-- Location: LCCOMB_X47_Y51_N12
\rDataCnt[3]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rDataCnt[3]~2_combout\ = (!\rDataCnt[3]~1_combout\) # (!\RstB~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datad => \rDataCnt[3]~1_combout\,
	combout => \rDataCnt[3]~2_combout\);

-- Location: FF_X47_Y51_N15
\rDataCnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rDataCnt~3_combout\,
	ena => \rDataCnt[3]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rDataCnt(0));

-- Location: LCCOMB_X47_Y51_N0
\rDataCnt~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rDataCnt~4_combout\ = (\rState.stIdle~q\ & (\RstB~input_o\ & (rDataCnt(0) $ (rDataCnt(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rState.stIdle~q\,
	datab => rDataCnt(0),
	datac => rDataCnt(1),
	datad => \RstB~input_o\,
	combout => \rDataCnt~4_combout\);

-- Location: FF_X47_Y51_N1
\rDataCnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rDataCnt~4_combout\,
	ena => \rDataCnt[3]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rDataCnt(1));

-- Location: LCCOMB_X47_Y51_N22
\Add1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~1_combout\ = rDataCnt(2) $ (((rDataCnt(0) & rDataCnt(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => rDataCnt(0),
	datac => rDataCnt(2),
	datad => rDataCnt(1),
	combout => \Add1~1_combout\);

-- Location: LCCOMB_X47_Y51_N26
\rDataCnt~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rDataCnt~5_combout\ = (\rState.stIdle~q\ & (\Add1~1_combout\ & \RstB~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rState.stIdle~q\,
	datac => \Add1~1_combout\,
	datad => \RstB~input_o\,
	combout => \rDataCnt~5_combout\);

-- Location: FF_X47_Y51_N27
\rDataCnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rDataCnt~5_combout\,
	ena => \rDataCnt[3]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rDataCnt(2));

-- Location: LCCOMB_X47_Y51_N4
\u_rState~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \u_rState~0_combout\ = (!rDataCnt(2) & (!rDataCnt(1) & (rDataCnt(0) & \rBuadEnd~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rDataCnt(2),
	datab => rDataCnt(1),
	datac => rDataCnt(0),
	datad => \rBuadEnd~q\,
	combout => \u_rState~0_combout\);

-- Location: LCCOMB_X47_Y51_N16
\Add1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Add1~0_combout\ = rDataCnt(3) $ (((rDataCnt(2) & (rDataCnt(0) & rDataCnt(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rDataCnt(2),
	datab => rDataCnt(3),
	datac => rDataCnt(0),
	datad => rDataCnt(1),
	combout => \Add1~0_combout\);

-- Location: LCCOMB_X47_Y51_N20
\rDataCnt~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rDataCnt~0_combout\ = (\RstB~input_o\ & (\rState.stIdle~q\ & \Add1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datac => \rState.stIdle~q\,
	datad => \Add1~0_combout\,
	combout => \rDataCnt~0_combout\);

-- Location: FF_X47_Y51_N21
\rDataCnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rDataCnt~0_combout\,
	ena => \rDataCnt[3]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rDataCnt(3));

-- Location: LCCOMB_X47_Y51_N24
\Selector3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Selector3~1_combout\ = (\Selector3~0_combout\) # ((\rState.stWtEnd~q\ & ((!rDataCnt(3)) # (!\u_rState~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector3~0_combout\,
	datab => \u_rState~0_combout\,
	datac => \rState.stWtEnd~q\,
	datad => rDataCnt(3),
	combout => \Selector3~1_combout\);

-- Location: FF_X47_Y51_N25
\rState.stWtEnd\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \Selector3~1_combout\,
	sclr => \ALT_INV_RstB~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rState.stWtEnd~q\);

-- Location: IOIBUF_X46_Y54_N22
\TxFfEmpty~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_TxFfEmpty,
	o => \TxFfEmpty~input_o\);

-- Location: LCCOMB_X47_Y51_N2
\rState~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rState~11_combout\ = ((!\rState.stIdle~q\ & \TxFfEmpty~input_o\)) # (!\RstB~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datac => \rState.stIdle~q\,
	datad => \TxFfEmpty~input_o\,
	combout => \rState~11_combout\);

-- Location: LCCOMB_X47_Y51_N30
\rState~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rState~12_combout\ = (!\rState~11_combout\ & (((!\u_rState~0_combout\) # (!rDataCnt(3))) # (!\rState.stWtEnd~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rState.stWtEnd~q\,
	datab => rDataCnt(3),
	datac => \u_rState~0_combout\,
	datad => \rState~11_combout\,
	combout => \rState~12_combout\);

-- Location: FF_X47_Y51_N31
\rState.stIdle\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rState~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rState.stIdle~q\);

-- Location: LCCOMB_X47_Y51_N28
\rState~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rState~10_combout\ = (\RstB~input_o\ & (!\rState.stIdle~q\ & !\TxFfEmpty~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datac => \rState.stIdle~q\,
	datad => \TxFfEmpty~input_o\,
	combout => \rState~10_combout\);

-- Location: FF_X47_Y51_N29
\rState.stRdReq\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rState~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rState.stRdReq~q\);

-- Location: LCCOMB_X49_Y51_N0
\rTxFfRdEn~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rTxFfRdEn~0_combout\ = (\rState.stRdReq~q\ & \RstB~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rState.stRdReq~q\,
	datad => \RstB~input_o\,
	combout => \rTxFfRdEn~0_combout\);

-- Location: FF_X49_Y51_N1
\rTxFfRdEn[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rTxFfRdEn~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rTxFfRdEn(0));

-- Location: IOIBUF_X49_Y54_N29
\TxFfRdData[1]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_TxFfRdData(1),
	o => \TxFfRdData[1]~input_o\);

-- Location: IOIBUF_X49_Y54_N15
\TxFfRdData[3]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_TxFfRdData(3),
	o => \TxFfRdData[3]~input_o\);

-- Location: IOIBUF_X49_Y54_N22
\TxFfRdData[4]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_TxFfRdData(4),
	o => \TxFfRdData[4]~input_o\);

-- Location: IOIBUF_X49_Y54_N1
\TxFfRdData[7]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_TxFfRdData(7),
	o => \TxFfRdData[7]~input_o\);

-- Location: LCCOMB_X49_Y51_N14
\rSerData~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~10_combout\ = (\TxFfRdData[7]~input_o\) # (!rTxFfRdEn(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rTxFfRdEn(1),
	datad => \TxFfRdData[7]~input_o\,
	combout => \rSerData~10_combout\);

-- Location: LCCOMB_X47_Y51_N8
\rSerData~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~1_combout\ = ((rTxFfRdEn(1)) # ((\rState.stIdle~q\ & \rBuadEnd~q\))) # (!\RstB~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datab => rTxFfRdEn(1),
	datac => \rState.stIdle~q\,
	datad => \rBuadEnd~q\,
	combout => \rSerData~1_combout\);

-- Location: FF_X49_Y51_N15
\rSerData[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rSerData~10_combout\,
	asdata => VCC,
	sload => \ALT_INV_RstB~input_o\,
	ena => \rSerData~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(8));

-- Location: IOIBUF_X51_Y54_N29
\TxFfRdData[6]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_TxFfRdData(6),
	o => \TxFfRdData[6]~input_o\);

-- Location: LCCOMB_X49_Y51_N28
\rSerData~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~9_combout\ = (rTxFfRdEn(1) & ((\TxFfRdData[6]~input_o\))) # (!rTxFfRdEn(1) & (rSerData(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rTxFfRdEn(1),
	datab => rSerData(8),
	datad => \TxFfRdData[6]~input_o\,
	combout => \rSerData~9_combout\);

-- Location: FF_X49_Y51_N29
\rSerData[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rSerData~9_combout\,
	asdata => VCC,
	sload => \ALT_INV_RstB~input_o\,
	ena => \rSerData~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(7));

-- Location: IOIBUF_X51_Y54_N15
\TxFfRdData[5]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_TxFfRdData(5),
	o => \TxFfRdData[5]~input_o\);

-- Location: LCCOMB_X49_Y51_N18
\rSerData~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~8_combout\ = (rTxFfRdEn(1) & ((\TxFfRdData[5]~input_o\))) # (!rTxFfRdEn(1) & (rSerData(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rTxFfRdEn(1),
	datab => rSerData(7),
	datad => \TxFfRdData[5]~input_o\,
	combout => \rSerData~8_combout\);

-- Location: FF_X49_Y51_N19
\rSerData[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rSerData~8_combout\,
	asdata => VCC,
	sload => \ALT_INV_RstB~input_o\,
	ena => \rSerData~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(6));

-- Location: LCCOMB_X49_Y51_N16
\rSerData~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~7_combout\ = (rTxFfRdEn(1) & (\TxFfRdData[4]~input_o\)) # (!rTxFfRdEn(1) & ((rSerData(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \TxFfRdData[4]~input_o\,
	datab => rSerData(6),
	datad => rTxFfRdEn(1),
	combout => \rSerData~7_combout\);

-- Location: FF_X49_Y51_N17
\rSerData[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rSerData~7_combout\,
	asdata => VCC,
	sload => \ALT_INV_RstB~input_o\,
	ena => \rSerData~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(5));

-- Location: LCCOMB_X49_Y51_N6
\rSerData~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~6_combout\ = (rTxFfRdEn(1) & (\TxFfRdData[3]~input_o\)) # (!rTxFfRdEn(1) & ((rSerData(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \TxFfRdData[3]~input_o\,
	datab => rSerData(5),
	datad => rTxFfRdEn(1),
	combout => \rSerData~6_combout\);

-- Location: FF_X49_Y51_N7
\rSerData[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rSerData~6_combout\,
	asdata => VCC,
	sload => \ALT_INV_RstB~input_o\,
	ena => \rSerData~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(4));

-- Location: IOIBUF_X49_Y54_N8
\TxFfRdData[2]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_TxFfRdData(2),
	o => \TxFfRdData[2]~input_o\);

-- Location: LCCOMB_X49_Y51_N20
\rSerData~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~5_combout\ = (rTxFfRdEn(1) & ((\TxFfRdData[2]~input_o\))) # (!rTxFfRdEn(1) & (rSerData(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rSerData(4),
	datab => \TxFfRdData[2]~input_o\,
	datad => rTxFfRdEn(1),
	combout => \rSerData~5_combout\);

-- Location: FF_X49_Y51_N21
\rSerData[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rSerData~5_combout\,
	asdata => VCC,
	sload => \ALT_INV_RstB~input_o\,
	ena => \rSerData~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(3));

-- Location: LCCOMB_X49_Y51_N10
\rSerData~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~4_combout\ = (rTxFfRdEn(1) & (\TxFfRdData[1]~input_o\)) # (!rTxFfRdEn(1) & ((rSerData(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \TxFfRdData[1]~input_o\,
	datab => rSerData(3),
	datad => rTxFfRdEn(1),
	combout => \rSerData~4_combout\);

-- Location: FF_X49_Y51_N11
\rSerData[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rSerData~4_combout\,
	asdata => VCC,
	sload => \ALT_INV_RstB~input_o\,
	ena => \rSerData~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(2));

-- Location: IOIBUF_X51_Y54_N22
\TxFfRdData[0]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_TxFfRdData(0),
	o => \TxFfRdData[0]~input_o\);

-- Location: LCCOMB_X49_Y51_N24
\rSerData~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~3_combout\ = (rTxFfRdEn(1) & ((\TxFfRdData[0]~input_o\))) # (!rTxFfRdEn(1) & (rSerData(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rSerData(2),
	datab => \TxFfRdData[0]~input_o\,
	datad => rTxFfRdEn(1),
	combout => \rSerData~3_combout\);

-- Location: FF_X49_Y51_N25
\rSerData[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rSerData~3_combout\,
	asdata => VCC,
	sload => \ALT_INV_RstB~input_o\,
	ena => \rSerData~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(1));

-- Location: LCCOMB_X49_Y51_N22
\rSerData[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData[0]~0_combout\ = ((rSerData(1) & !rTxFfRdEn(1))) # (!\RstB~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datab => rSerData(1),
	datad => rTxFfRdEn(1),
	combout => \rSerData[0]~0_combout\);

-- Location: LCCOMB_X49_Y51_N2
\rSerData[0]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData[0]~2_combout\ = (\rSerData~1_combout\ & (\rSerData[0]~0_combout\)) # (!\rSerData~1_combout\ & ((rSerData(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rSerData[0]~0_combout\,
	datac => rSerData(0),
	datad => \rSerData~1_combout\,
	combout => \rSerData[0]~2_combout\);

-- Location: FF_X49_Y51_N3
\rSerData[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rSerData[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(0));

-- Location: UNVM_X0_Y40_N40
\~QUARTUS_CREATED_UNVM~\ : fiftyfivenm_unvm
-- pragma translate_off
GENERIC MAP (
	addr_range1_end_addr => -1,
	addr_range1_offset => -1,
	addr_range2_offset => -1,
	is_compressed_image => "false",
	is_dual_boot => "false",
	is_eram_skip => "false",
	max_ufm_valid_addr => -1,
	max_valid_addr => -1,
	min_ufm_valid_addr => -1,
	min_valid_addr => -1,
	part_name => "quartus_created_unvm",
	reserve_block => "true")
-- pragma translate_on
PORT MAP (
	nosc_ena => \~GND~combout\,
	xe_ye => \~GND~combout\,
	se => \~GND~combout\,
	busy => \~QUARTUS_CREATED_UNVM~~busy\);

-- Location: ADCBLOCK_X43_Y52_N0
\~QUARTUS_CREATED_ADC1~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 1,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~GND~combout\,
	usr_pwd => VCC,
	tsen => \~GND~combout\,
	chsel => \~QUARTUS_CREATED_ADC1~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC1~~eoc\);

-- Location: ADCBLOCK_X43_Y51_N0
\~QUARTUS_CREATED_ADC2~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 2,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~GND~combout\,
	usr_pwd => VCC,
	tsen => \~GND~combout\,
	chsel => \~QUARTUS_CREATED_ADC2~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC2~~eoc\);

ww_TxFfRdEn <= \TxFfRdEn~output_o\;

ww_SerDataOut <= \SerDataOut~output_o\;
END structure;


