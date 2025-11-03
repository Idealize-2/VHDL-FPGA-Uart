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

-- DATE "11/03/2025 13:16:56"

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
	TxFfRdEn : OUT std_logic;
	SerDataOut : OUT std_logic
	);
END TxSerial;

-- Design Ports Information
-- TxFfRdEn	=>  Location: PIN_D7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SerDataOut	=>  Location: PIN_C6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- RstB	=>  Location: PIN_E9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Clk	=>  Location: PIN_M8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfEmpty	=>  Location: PIN_B5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[0]	=>  Location: PIN_A5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[1]	=>  Location: PIN_B7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[2]	=>  Location: PIN_D8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[3]	=>  Location: PIN_D9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[4]	=>  Location: PIN_J10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[5]	=>  Location: PIN_A4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[6]	=>  Location: PIN_H11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- TxFfRdData[7]	=>  Location: PIN_D10,	 I/O Standard: 2.5 V,	 Current Strength: Default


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
SIGNAL \TxFfEmpty~input_o\ : std_logic;
SIGNAL \ffReadEN~1_combout\ : std_logic;
SIGNAL \BaudCnt[0]~10_combout\ : std_logic;
SIGNAL \~GND~combout\ : std_logic;
SIGNAL \BaudCnt[4]~14_combout\ : std_logic;
SIGNAL \BaudCnt[0]~11\ : std_logic;
SIGNAL \BaudCnt[1]~12_combout\ : std_logic;
SIGNAL \BaudCnt[1]~13\ : std_logic;
SIGNAL \BaudCnt[2]~15_combout\ : std_logic;
SIGNAL \BaudCnt[2]~16\ : std_logic;
SIGNAL \BaudCnt[3]~17_combout\ : std_logic;
SIGNAL \BaudCnt[3]~18\ : std_logic;
SIGNAL \BaudCnt[4]~19_combout\ : std_logic;
SIGNAL \BaudCnt[4]~20\ : std_logic;
SIGNAL \BaudCnt[5]~21_combout\ : std_logic;
SIGNAL \BaudCnt[5]~22\ : std_logic;
SIGNAL \BaudCnt[6]~23_combout\ : std_logic;
SIGNAL \BaudCnt[6]~24\ : std_logic;
SIGNAL \BaudCnt[7]~25_combout\ : std_logic;
SIGNAL \BaudCnt[7]~26\ : std_logic;
SIGNAL \BaudCnt[8]~27_combout\ : std_logic;
SIGNAL \BaudCnt[8]~28\ : std_logic;
SIGNAL \BaudCnt[9]~29_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Equal0~2_combout\ : std_logic;
SIGNAL \BaudEnd~0_combout\ : std_logic;
SIGNAL \BaudEnd~q\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \cState.sStart~q\ : std_logic;
SIGNAL \rDataCnt[0]~4_combout\ : std_logic;
SIGNAL \rDataCnt[0]~5\ : std_logic;
SIGNAL \rDataCnt[1]~6_combout\ : std_logic;
SIGNAL \rDataCnt[1]~7\ : std_logic;
SIGNAL \rDataCnt[2]~8_combout\ : std_logic;
SIGNAL \rDataCnt[2]~9\ : std_logic;
SIGNAL \rDataCnt[3]~10_combout\ : std_logic;
SIGNAL \Selector2~0_combout\ : std_logic;
SIGNAL \cState.sData~q\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \cState.sStop~q\ : std_logic;
SIGNAL \cState~8_combout\ : std_logic;
SIGNAL \cState~9_combout\ : std_logic;
SIGNAL \cState.sIdle~q\ : std_logic;
SIGNAL \SerEnd~0_combout\ : std_logic;
SIGNAL \SerEnd~1_combout\ : std_logic;
SIGNAL \SerEnd~2_combout\ : std_logic;
SIGNAL \SerEnd~q\ : std_logic;
SIGNAL \Selector6~0_combout\ : std_logic;
SIGNAL \cFiFo_State.fStop~q\ : std_logic;
SIGNAL \cFiFo_State~9_combout\ : std_logic;
SIGNAL \cFiFo_State~10_combout\ : std_logic;
SIGNAL \cFiFo_State.fIdle~q\ : std_logic;
SIGNAL \cFiFo_State~8_combout\ : std_logic;
SIGNAL \cFiFo_State.fRead~q\ : std_logic;
SIGNAL \cFiFo_State~7_combout\ : std_logic;
SIGNAL \cFiFo_State.fwrite~q\ : std_logic;
SIGNAL \TxFfRdData[0]~input_o\ : std_logic;
SIGNAL \TxFfRdData[1]~input_o\ : std_logic;
SIGNAL \TxFfRdData[2]~input_o\ : std_logic;
SIGNAL \TxFfRdData[4]~input_o\ : std_logic;
SIGNAL \TxFfRdData[6]~input_o\ : std_logic;
SIGNAL \TxFfRdData[7]~input_o\ : std_logic;
SIGNAL \rSerData~9_combout\ : std_logic;
SIGNAL \rSerData[1]~2_combout\ : std_logic;
SIGNAL \rSerData~8_combout\ : std_logic;
SIGNAL \TxFfRdData[5]~input_o\ : std_logic;
SIGNAL \rSerData~7_combout\ : std_logic;
SIGNAL \rSerData~6_combout\ : std_logic;
SIGNAL \TxFfRdData[3]~input_o\ : std_logic;
SIGNAL \rSerData~5_combout\ : std_logic;
SIGNAL \rSerData~4_combout\ : std_logic;
SIGNAL \rSerData~3_combout\ : std_logic;
SIGNAL \rSerData~1_combout\ : std_logic;
SIGNAL \rSerData~0_combout\ : std_logic;
SIGNAL rSerData : std_logic_vector(9 DOWNTO 0);
SIGNAL BaudCnt : std_logic_vector(9 DOWNTO 0);
SIGNAL rDataCnt : std_logic_vector(3 DOWNTO 0);
SIGNAL ffReadEN : std_logic_vector(1 DOWNTO 0);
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

-- Location: IOOBUF_X29_Y39_N16
\TxFfRdEn~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \cFiFo_State.fwrite~q\,
	devoe => ww_devoe,
	o => \TxFfRdEn~output_o\);

-- Location: IOOBUF_X29_Y39_N9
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

-- Location: IOIBUF_X29_Y39_N1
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

-- Location: IOIBUF_X26_Y39_N29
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

-- Location: LCCOMB_X30_Y37_N20
\ffReadEN~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \ffReadEN~1_combout\ = (\RstB~input_o\ & \cFiFo_State.fwrite~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \RstB~input_o\,
	datad => \cFiFo_State.fwrite~q\,
	combout => \ffReadEN~1_combout\);

-- Location: FF_X30_Y37_N21
\ffReadEN[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \ffReadEN~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => ffReadEN(1));

-- Location: LCCOMB_X32_Y37_N6
\BaudCnt[0]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \BaudCnt[0]~10_combout\ = BaudCnt(0) $ (VCC)
-- \BaudCnt[0]~11\ = CARRY(BaudCnt(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => BaudCnt(0),
	datad => VCC,
	combout => \BaudCnt[0]~10_combout\,
	cout => \BaudCnt[0]~11\);

-- Location: LCCOMB_X32_Y37_N28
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

-- Location: LCCOMB_X32_Y37_N26
\BaudCnt[4]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \BaudCnt[4]~14_combout\ = (!\Equal0~2_combout\) # (!\RstB~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \RstB~input_o\,
	datad => \Equal0~2_combout\,
	combout => \BaudCnt[4]~14_combout\);

-- Location: FF_X32_Y37_N7
\BaudCnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \BaudCnt[0]~10_combout\,
	asdata => \~GND~combout\,
	sload => \BaudCnt[4]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BaudCnt(0));

-- Location: LCCOMB_X32_Y37_N8
\BaudCnt[1]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \BaudCnt[1]~12_combout\ = (BaudCnt(1) & (\BaudCnt[0]~11\ & VCC)) # (!BaudCnt(1) & (!\BaudCnt[0]~11\))
-- \BaudCnt[1]~13\ = CARRY((!BaudCnt(1) & !\BaudCnt[0]~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => BaudCnt(1),
	datad => VCC,
	cin => \BaudCnt[0]~11\,
	combout => \BaudCnt[1]~12_combout\,
	cout => \BaudCnt[1]~13\);

-- Location: FF_X32_Y37_N9
\BaudCnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \BaudCnt[1]~12_combout\,
	asdata => VCC,
	sload => \BaudCnt[4]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BaudCnt(1));

-- Location: LCCOMB_X32_Y37_N10
\BaudCnt[2]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \BaudCnt[2]~15_combout\ = (BaudCnt(2) & ((GND) # (!\BaudCnt[1]~13\))) # (!BaudCnt(2) & (\BaudCnt[1]~13\ $ (GND)))
-- \BaudCnt[2]~16\ = CARRY((BaudCnt(2)) # (!\BaudCnt[1]~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => BaudCnt(2),
	datad => VCC,
	cin => \BaudCnt[1]~13\,
	combout => \BaudCnt[2]~15_combout\,
	cout => \BaudCnt[2]~16\);

-- Location: FF_X32_Y37_N11
\BaudCnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \BaudCnt[2]~15_combout\,
	asdata => \~GND~combout\,
	sload => \BaudCnt[4]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BaudCnt(2));

-- Location: LCCOMB_X32_Y37_N12
\BaudCnt[3]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \BaudCnt[3]~17_combout\ = (BaudCnt(3) & (\BaudCnt[2]~16\ & VCC)) # (!BaudCnt(3) & (!\BaudCnt[2]~16\))
-- \BaudCnt[3]~18\ = CARRY((!BaudCnt(3) & !\BaudCnt[2]~16\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => BaudCnt(3),
	datad => VCC,
	cin => \BaudCnt[2]~16\,
	combout => \BaudCnt[3]~17_combout\,
	cout => \BaudCnt[3]~18\);

-- Location: FF_X32_Y37_N13
\BaudCnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \BaudCnt[3]~17_combout\,
	asdata => \~GND~combout\,
	sload => \BaudCnt[4]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BaudCnt(3));

-- Location: LCCOMB_X32_Y37_N14
\BaudCnt[4]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \BaudCnt[4]~19_combout\ = (BaudCnt(4) & ((GND) # (!\BaudCnt[3]~18\))) # (!BaudCnt(4) & (\BaudCnt[3]~18\ $ (GND)))
-- \BaudCnt[4]~20\ = CARRY((BaudCnt(4)) # (!\BaudCnt[3]~18\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => BaudCnt(4),
	datad => VCC,
	cin => \BaudCnt[3]~18\,
	combout => \BaudCnt[4]~19_combout\,
	cout => \BaudCnt[4]~20\);

-- Location: FF_X32_Y37_N15
\BaudCnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \BaudCnt[4]~19_combout\,
	asdata => VCC,
	sload => \BaudCnt[4]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BaudCnt(4));

-- Location: LCCOMB_X32_Y37_N16
\BaudCnt[5]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \BaudCnt[5]~21_combout\ = (BaudCnt(5) & (\BaudCnt[4]~20\ & VCC)) # (!BaudCnt(5) & (!\BaudCnt[4]~20\))
-- \BaudCnt[5]~22\ = CARRY((!BaudCnt(5) & !\BaudCnt[4]~20\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => BaudCnt(5),
	datad => VCC,
	cin => \BaudCnt[4]~20\,
	combout => \BaudCnt[5]~21_combout\,
	cout => \BaudCnt[5]~22\);

-- Location: FF_X32_Y37_N17
\BaudCnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \BaudCnt[5]~21_combout\,
	asdata => VCC,
	sload => \BaudCnt[4]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BaudCnt(5));

-- Location: LCCOMB_X32_Y37_N18
\BaudCnt[6]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \BaudCnt[6]~23_combout\ = (BaudCnt(6) & ((GND) # (!\BaudCnt[5]~22\))) # (!BaudCnt(6) & (\BaudCnt[5]~22\ $ (GND)))
-- \BaudCnt[6]~24\ = CARRY((BaudCnt(6)) # (!\BaudCnt[5]~22\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => BaudCnt(6),
	datad => VCC,
	cin => \BaudCnt[5]~22\,
	combout => \BaudCnt[6]~23_combout\,
	cout => \BaudCnt[6]~24\);

-- Location: FF_X32_Y37_N19
\BaudCnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \BaudCnt[6]~23_combout\,
	asdata => \~GND~combout\,
	sload => \BaudCnt[4]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BaudCnt(6));

-- Location: LCCOMB_X32_Y37_N20
\BaudCnt[7]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \BaudCnt[7]~25_combout\ = (BaudCnt(7) & (\BaudCnt[6]~24\ & VCC)) # (!BaudCnt(7) & (!\BaudCnt[6]~24\))
-- \BaudCnt[7]~26\ = CARRY((!BaudCnt(7) & !\BaudCnt[6]~24\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => BaudCnt(7),
	datad => VCC,
	cin => \BaudCnt[6]~24\,
	combout => \BaudCnt[7]~25_combout\,
	cout => \BaudCnt[7]~26\);

-- Location: FF_X32_Y37_N21
\BaudCnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \BaudCnt[7]~25_combout\,
	asdata => VCC,
	sload => \BaudCnt[4]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BaudCnt(7));

-- Location: LCCOMB_X32_Y37_N22
\BaudCnt[8]~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \BaudCnt[8]~27_combout\ = (BaudCnt(8) & ((GND) # (!\BaudCnt[7]~26\))) # (!BaudCnt(8) & (\BaudCnt[7]~26\ $ (GND)))
-- \BaudCnt[8]~28\ = CARRY((BaudCnt(8)) # (!\BaudCnt[7]~26\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => BaudCnt(8),
	datad => VCC,
	cin => \BaudCnt[7]~26\,
	combout => \BaudCnt[8]~27_combout\,
	cout => \BaudCnt[8]~28\);

-- Location: FF_X32_Y37_N23
\BaudCnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \BaudCnt[8]~27_combout\,
	asdata => VCC,
	sload => \BaudCnt[4]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BaudCnt(8));

-- Location: LCCOMB_X32_Y37_N24
\BaudCnt[9]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \BaudCnt[9]~29_combout\ = \BaudCnt[8]~28\ $ (!BaudCnt(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => BaudCnt(9),
	cin => \BaudCnt[8]~28\,
	combout => \BaudCnt[9]~29_combout\);

-- Location: FF_X32_Y37_N25
\BaudCnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \BaudCnt[9]~29_combout\,
	asdata => \~GND~combout\,
	sload => \BaudCnt[4]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BaudCnt(9));

-- Location: LCCOMB_X32_Y37_N4
\Equal0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ((BaudCnt(1)) # ((BaudCnt(2)) # (BaudCnt(3)))) # (!BaudCnt(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => BaudCnt(0),
	datab => BaudCnt(1),
	datac => BaudCnt(2),
	datad => BaudCnt(3),
	combout => \Equal0~0_combout\);

-- Location: LCCOMB_X32_Y37_N2
\Equal0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = (BaudCnt(7)) # ((BaudCnt(5)) # ((BaudCnt(4)) # (BaudCnt(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => BaudCnt(7),
	datab => BaudCnt(5),
	datac => BaudCnt(4),
	datad => BaudCnt(6),
	combout => \Equal0~1_combout\);

-- Location: LCCOMB_X32_Y37_N0
\Equal0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Equal0~2_combout\ = (BaudCnt(8)) # ((BaudCnt(9)) # ((\Equal0~0_combout\) # (\Equal0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => BaudCnt(8),
	datab => BaudCnt(9),
	datac => \Equal0~0_combout\,
	datad => \Equal0~1_combout\,
	combout => \Equal0~2_combout\);

-- Location: LCCOMB_X31_Y37_N26
\BaudEnd~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \BaudEnd~0_combout\ = (\RstB~input_o\ & !\Equal0~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datac => \Equal0~2_combout\,
	combout => \BaudEnd~0_combout\);

-- Location: FF_X31_Y37_N27
BaudEnd : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \BaudEnd~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BaudEnd~q\);

-- Location: LCCOMB_X29_Y37_N10
\Selector1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Selector1~0_combout\ = (ffReadEN(1) & (((!\BaudEnd~q\ & \cState.sStart~q\)) # (!\cState.sIdle~q\))) # (!ffReadEN(1) & (!\BaudEnd~q\ & (\cState.sStart~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ffReadEN(1),
	datab => \BaudEnd~q\,
	datac => \cState.sStart~q\,
	datad => \cState.sIdle~q\,
	combout => \Selector1~0_combout\);

-- Location: FF_X29_Y37_N11
\cState.sStart\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \Selector1~0_combout\,
	sclr => \ALT_INV_RstB~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cState.sStart~q\);

-- Location: LCCOMB_X30_Y37_N6
\rDataCnt[0]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rDataCnt[0]~4_combout\ = (rDataCnt(0) & (\BaudEnd~q\ $ (VCC))) # (!rDataCnt(0) & (\BaudEnd~q\ & VCC))
-- \rDataCnt[0]~5\ = CARRY((rDataCnt(0) & \BaudEnd~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rDataCnt(0),
	datab => \BaudEnd~q\,
	datad => VCC,
	combout => \rDataCnt[0]~4_combout\,
	cout => \rDataCnt[0]~5\);

-- Location: FF_X30_Y37_N7
\rDataCnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rDataCnt[0]~4_combout\,
	sclr => ffReadEN(1),
	ena => \RstB~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rDataCnt(0));

-- Location: LCCOMB_X30_Y37_N8
\rDataCnt[1]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rDataCnt[1]~6_combout\ = (rDataCnt(1) & (!\rDataCnt[0]~5\)) # (!rDataCnt(1) & ((\rDataCnt[0]~5\) # (GND)))
-- \rDataCnt[1]~7\ = CARRY((!\rDataCnt[0]~5\) # (!rDataCnt(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rDataCnt(1),
	datad => VCC,
	cin => \rDataCnt[0]~5\,
	combout => \rDataCnt[1]~6_combout\,
	cout => \rDataCnt[1]~7\);

-- Location: FF_X30_Y37_N9
\rDataCnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rDataCnt[1]~6_combout\,
	sclr => ffReadEN(1),
	ena => \RstB~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rDataCnt(1));

-- Location: LCCOMB_X30_Y37_N10
\rDataCnt[2]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rDataCnt[2]~8_combout\ = (rDataCnt(2) & (\rDataCnt[1]~7\ $ (GND))) # (!rDataCnt(2) & (!\rDataCnt[1]~7\ & VCC))
-- \rDataCnt[2]~9\ = CARRY((rDataCnt(2) & !\rDataCnt[1]~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rDataCnt(2),
	datad => VCC,
	cin => \rDataCnt[1]~7\,
	combout => \rDataCnt[2]~8_combout\,
	cout => \rDataCnt[2]~9\);

-- Location: FF_X30_Y37_N11
\rDataCnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rDataCnt[2]~8_combout\,
	sclr => ffReadEN(1),
	ena => \RstB~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rDataCnt(2));

-- Location: LCCOMB_X30_Y37_N12
\rDataCnt[3]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rDataCnt[3]~10_combout\ = \rDataCnt[2]~9\ $ (rDataCnt(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => rDataCnt(3),
	cin => \rDataCnt[2]~9\,
	combout => \rDataCnt[3]~10_combout\);

-- Location: FF_X30_Y37_N13
\rDataCnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rDataCnt[3]~10_combout\,
	sclr => ffReadEN(1),
	ena => \RstB~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rDataCnt(3));

-- Location: LCCOMB_X29_Y37_N6
\Selector2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Selector2~0_combout\ = (\BaudEnd~q\ & ((\cState.sStart~q\) # ((!rDataCnt(3) & \cState.sData~q\)))) # (!\BaudEnd~q\ & (((\cState.sData~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cState.sStart~q\,
	datab => rDataCnt(3),
	datac => \cState.sData~q\,
	datad => \BaudEnd~q\,
	combout => \Selector2~0_combout\);

-- Location: FF_X29_Y37_N7
\cState.sData\ : dffeas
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
	q => \cState.sData~q\);

-- Location: LCCOMB_X29_Y37_N16
\Selector3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = (\BaudEnd~q\ & (\cState.sData~q\ & (rDataCnt(3)))) # (!\BaudEnd~q\ & (((\cState.sStop~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cState.sData~q\,
	datab => rDataCnt(3),
	datac => \cState.sStop~q\,
	datad => \BaudEnd~q\,
	combout => \Selector3~0_combout\);

-- Location: FF_X29_Y37_N17
\cState.sStop\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \Selector3~0_combout\,
	sclr => \ALT_INV_RstB~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cState.sStop~q\);

-- Location: LCCOMB_X30_Y37_N2
\cState~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cState~8_combout\ = (\cState.sStop~q\ & ((\BaudEnd~q\) # ((!ffReadEN(1) & !\cState.sIdle~q\)))) # (!\cState.sStop~q\ & (!ffReadEN(1) & (!\cState.sIdle~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cState.sStop~q\,
	datab => ffReadEN(1),
	datac => \cState.sIdle~q\,
	datad => \BaudEnd~q\,
	combout => \cState~8_combout\);

-- Location: LCCOMB_X30_Y37_N4
\cState~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cState~9_combout\ = (\RstB~input_o\ & !\cState~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \RstB~input_o\,
	datad => \cState~8_combout\,
	combout => \cState~9_combout\);

-- Location: FF_X30_Y37_N5
\cState.sIdle\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \cState~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cState.sIdle~q\);

-- Location: LCCOMB_X30_Y37_N30
\SerEnd~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \SerEnd~0_combout\ = (\SerEnd~q\ & (((\cState.sIdle~q\) # (!ffReadEN(1))) # (!\RstB~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datab => \SerEnd~q\,
	datac => \cState.sIdle~q\,
	datad => ffReadEN(1),
	combout => \SerEnd~0_combout\);

-- Location: LCCOMB_X30_Y37_N24
\SerEnd~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \SerEnd~1_combout\ = (rDataCnt(3) & (\cState.sData~q\ & (\RstB~input_o\ & \BaudEnd~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rDataCnt(3),
	datab => \cState.sData~q\,
	datac => \RstB~input_o\,
	datad => \BaudEnd~q\,
	combout => \SerEnd~1_combout\);

-- Location: LCCOMB_X30_Y37_N16
\SerEnd~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \SerEnd~2_combout\ = (\SerEnd~0_combout\) # ((\cState.sIdle~q\ & \SerEnd~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SerEnd~0_combout\,
	datab => \cState.sIdle~q\,
	datad => \SerEnd~1_combout\,
	combout => \SerEnd~2_combout\);

-- Location: FF_X30_Y37_N17
SerEnd : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \SerEnd~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SerEnd~q\);

-- Location: LCCOMB_X29_Y37_N12
\Selector6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Selector6~0_combout\ = (\cFiFo_State.fwrite~q\) # ((!\SerEnd~q\ & \cFiFo_State.fStop~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SerEnd~q\,
	datac => \cFiFo_State.fStop~q\,
	datad => \cFiFo_State.fwrite~q\,
	combout => \Selector6~0_combout\);

-- Location: FF_X29_Y37_N13
\cFiFo_State.fStop\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \Selector6~0_combout\,
	sclr => \ALT_INV_RstB~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cFiFo_State.fStop~q\);

-- Location: LCCOMB_X30_Y37_N14
\cFiFo_State~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cFiFo_State~9_combout\ = (\cFiFo_State.fStop~q\ & ((\SerEnd~q\) # ((!\cFiFo_State.fIdle~q\ & \TxFfEmpty~input_o\)))) # (!\cFiFo_State.fStop~q\ & (!\cFiFo_State.fIdle~q\ & (\TxFfEmpty~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cFiFo_State.fStop~q\,
	datab => \cFiFo_State.fIdle~q\,
	datac => \TxFfEmpty~input_o\,
	datad => \SerEnd~q\,
	combout => \cFiFo_State~9_combout\);

-- Location: LCCOMB_X30_Y37_N18
\cFiFo_State~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cFiFo_State~10_combout\ = (\RstB~input_o\ & !\cFiFo_State~9_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datac => \cFiFo_State~9_combout\,
	combout => \cFiFo_State~10_combout\);

-- Location: FF_X30_Y37_N19
\cFiFo_State.fIdle\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \cFiFo_State~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cFiFo_State.fIdle~q\);

-- Location: LCCOMB_X30_Y37_N26
\cFiFo_State~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cFiFo_State~8_combout\ = (\RstB~input_o\ & (!\TxFfEmpty~input_o\ & !\cFiFo_State.fIdle~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datac => \TxFfEmpty~input_o\,
	datad => \cFiFo_State.fIdle~q\,
	combout => \cFiFo_State~8_combout\);

-- Location: FF_X30_Y37_N27
\cFiFo_State.fRead\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \cFiFo_State~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cFiFo_State.fRead~q\);

-- Location: LCCOMB_X30_Y37_N28
\cFiFo_State~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \cFiFo_State~7_combout\ = (\cFiFo_State.fRead~q\ & \RstB~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cFiFo_State.fRead~q\,
	datac => \RstB~input_o\,
	combout => \cFiFo_State~7_combout\);

-- Location: FF_X30_Y37_N29
\cFiFo_State.fwrite\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \cFiFo_State~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cFiFo_State.fwrite~q\);

-- Location: IOIBUF_X31_Y39_N15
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

-- Location: IOIBUF_X34_Y39_N22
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

-- Location: IOIBUF_X31_Y39_N1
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

-- Location: IOIBUF_X34_Y39_N8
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

-- Location: IOIBUF_X34_Y39_N15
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

-- Location: IOIBUF_X31_Y39_N29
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

-- Location: LCCOMB_X31_Y37_N24
\rSerData~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~9_combout\ = (\TxFfRdData[7]~input_o\) # (!ffReadEN(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \TxFfRdData[7]~input_o\,
	datad => ffReadEN(1),
	combout => \rSerData~9_combout\);

-- Location: LCCOMB_X31_Y37_N16
\rSerData[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData[1]~2_combout\ = ((\BaudEnd~q\) # (ffReadEN(1))) # (!\RstB~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RstB~input_o\,
	datac => \BaudEnd~q\,
	datad => ffReadEN(1),
	combout => \rSerData[1]~2_combout\);

-- Location: FF_X31_Y37_N25
\rSerData[8]\ : dffeas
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
	ena => \rSerData[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(8));

-- Location: LCCOMB_X31_Y37_N22
\rSerData~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~8_combout\ = (ffReadEN(1) & (\TxFfRdData[6]~input_o\)) # (!ffReadEN(1) & ((rSerData(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \TxFfRdData[6]~input_o\,
	datab => ffReadEN(1),
	datad => rSerData(8),
	combout => \rSerData~8_combout\);

-- Location: FF_X31_Y37_N23
\rSerData[7]\ : dffeas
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
	ena => \rSerData[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(7));

-- Location: IOIBUF_X31_Y39_N22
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

-- Location: LCCOMB_X31_Y37_N20
\rSerData~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~7_combout\ = (ffReadEN(1) & ((\TxFfRdData[5]~input_o\))) # (!ffReadEN(1) & (rSerData(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rSerData(7),
	datab => ffReadEN(1),
	datad => \TxFfRdData[5]~input_o\,
	combout => \rSerData~7_combout\);

-- Location: FF_X31_Y37_N21
\rSerData[6]\ : dffeas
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
	ena => \rSerData[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(6));

-- Location: LCCOMB_X31_Y37_N6
\rSerData~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~6_combout\ = (ffReadEN(1) & (\TxFfRdData[4]~input_o\)) # (!ffReadEN(1) & ((rSerData(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \TxFfRdData[4]~input_o\,
	datab => ffReadEN(1),
	datad => rSerData(6),
	combout => \rSerData~6_combout\);

-- Location: FF_X31_Y37_N7
\rSerData[5]\ : dffeas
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
	ena => \rSerData[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(5));

-- Location: IOIBUF_X31_Y39_N8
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

-- Location: LCCOMB_X31_Y37_N4
\rSerData~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~5_combout\ = (ffReadEN(1) & ((\TxFfRdData[3]~input_o\))) # (!ffReadEN(1) & (rSerData(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rSerData(5),
	datab => ffReadEN(1),
	datad => \TxFfRdData[3]~input_o\,
	combout => \rSerData~5_combout\);

-- Location: FF_X31_Y37_N5
\rSerData[4]\ : dffeas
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
	ena => \rSerData[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(4));

-- Location: LCCOMB_X31_Y37_N18
\rSerData~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~4_combout\ = (ffReadEN(1) & (\TxFfRdData[2]~input_o\)) # (!ffReadEN(1) & ((rSerData(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \TxFfRdData[2]~input_o\,
	datab => rSerData(4),
	datad => ffReadEN(1),
	combout => \rSerData~4_combout\);

-- Location: FF_X31_Y37_N19
\rSerData[3]\ : dffeas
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
	ena => \rSerData[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(3));

-- Location: LCCOMB_X31_Y37_N28
\rSerData~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~3_combout\ = (ffReadEN(1) & (\TxFfRdData[1]~input_o\)) # (!ffReadEN(1) & ((rSerData(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \TxFfRdData[1]~input_o\,
	datab => ffReadEN(1),
	datad => rSerData(3),
	combout => \rSerData~3_combout\);

-- Location: FF_X31_Y37_N29
\rSerData[2]\ : dffeas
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
	ena => \rSerData[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(2));

-- Location: LCCOMB_X31_Y37_N10
\rSerData~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~1_combout\ = (ffReadEN(1) & (\TxFfRdData[0]~input_o\)) # (!ffReadEN(1) & ((rSerData(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \TxFfRdData[0]~input_o\,
	datab => ffReadEN(1),
	datad => rSerData(2),
	combout => \rSerData~1_combout\);

-- Location: FF_X31_Y37_N11
\rSerData[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rSerData~1_combout\,
	asdata => VCC,
	sload => \ALT_INV_RstB~input_o\,
	ena => \rSerData[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rSerData(1));

-- Location: LCCOMB_X31_Y37_N12
\rSerData~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \rSerData~0_combout\ = (!ffReadEN(1) & ((\BaudEnd~q\ & ((rSerData(1)))) # (!\BaudEnd~q\ & (rSerData(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \BaudEnd~q\,
	datab => ffReadEN(1),
	datac => rSerData(0),
	datad => rSerData(1),
	combout => \rSerData~0_combout\);

-- Location: FF_X31_Y37_N13
\rSerData[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputclkctrl_outclk\,
	d => \rSerData~0_combout\,
	asdata => VCC,
	sload => \ALT_INV_RstB~input_o\,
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


