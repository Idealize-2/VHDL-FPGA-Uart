library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.STD_LOGIC_ARITH.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

Entity TxSerial Is
Port(
	RstB		: in	std_logic;
	Clk			: in	std_logic;
	
	TxFfEmpty	: in	std_logic;
	TxFfRdData	: in	std_logic_vector( 7 downto 0 );
	TxFfRdEn	: out	std_logic;
	
	SerDataOut	: out	std_logic
);
End Entity TxSerial;

Architecture rtl Of TxSerial Is

----------------------------------------------------------------------------------
-- Constant declaration
----------------------------------------------------------------------------------

	constant C_BAUD_CNT : std_logic_vector(9 downto 0) := "0110110010"; --434 for 115200 with 50MHz clock
----------------------------------------------------------------------------------	
-- Signal declaration
----------------------------------------------------------------------------------
	-- State Machine
	type State is (sIdle,sStart,sData,sStop);
	signal cState : State;

	-- FiFo Read State
	type fState is (fIdle,fRead,fwrite,fStop); 
	signal cFiFo_State : fState;

	signal ffReadEN : std_logic_vector (1 downto 0);

	-- Baudrate Cnt/End
	signal BaudCnt : std_logic_vector(9 downto 0);
	signal BaudEnd : std_logic;

	-- rSerData
	signal rSerData : std_logic_vector(9 downto 0); -- 1 start, 8 data, 1 stop
	signal rDataCnt : std_logic_vector(3 downto 0); -- 8 bits data
	signal SerEnd : std_logic;

Begin

----------------------------------------------------------------------------------
-- Output assignment
----------------------------------------------------------------------------------
SerDataOut <= rSerData(0); 
TxFfRdEn <= ffReadEN(0);

----------------------------------------------------------------------------------
-- State Machine
----------------------------------------------------------------------------------
p_StateMachine : Process (Clk) Is
Begin 
	if( rising_edge(Clk) ) then
		if( RstB='0' ) then
			cState <= sIdle;
		else
			case cState is
				when sIdle =>
					if( ffReadEN(1) = '1' ) then
						cState <= sStart;
						SerEnd <= '0';
					else
						cState <= sIdle;
					end if;
				when sStart =>
					if( BaudEnd = '1' ) then
						cState <= sData;
					else
						cState <= sStart;
					end if;
				when sData =>
					if( BaudEnd = '1' and rDataCnt(3) = '1' ) then
						cState <= sStop;
						SerEnd <= '1';
					else
						cState <= sData;
					end if;
				when sStop =>
					if( BaudEnd = '1' ) then
						cState <= sIdle;
					else
						cState <= sStop;
					end if;
				when others =>
					cState <= sIdle;
			end case;
		end if;
	end if;
End Process p_StateMachine;


----------------------------------------------------------------------------------
-- BaudRate Count/End
----------------------------------------------------------------------------------

p_BaudCnt : Process (Clk) Is
Begin 
	if( rising_edge(Clk) ) then
		if( RstB='0' ) then
			BaudCnt <= C_BAUD_CNT;
		else
			if( BaudCnt = 1) then
				BaudCnt <= C_BAUD_CNT;
			else
				BaudCnt <= BaudCnt - 1;
			end if;
		end if;
	end if;
End Process p_BaudCnt;

p_BaudEnd : Process (Clk) Is
Begin 
	if( rising_edge(Clk) ) then
		if( RstB='0' ) then
			BaudEnd <= '0';
		else
			if( BaudCnt = 1) then
				BaudEnd <= '1';
			else
				BaudEnd <= '0';
			end if;
		end if;
	end if;
End Process p_BaudEnd;

----------------------------------------------------------------------------------
-- Read Serial Data
----------------------------------------------------------------------------------
p_rSerData : Process (Clk) Is
Begin 
	if( rising_edge(Clk) ) then
		if( RstB='0' ) then
			rSerData <= (others => '1');
		else
			if( ffReadEN(1) = '1') then
				rSerData <= '1' & TxFfRdData & '0'; -- construct start, data, stop
				rDataCnt <= "0000";
			elsif ( BaudEnd = '1' ) then
				rSerData <= '1' & rSerData(9 downto 1); -- shift right after sending LSB bit
				rDataCnt <= rDataCnt + 1;
			else
				rSerData <= rSerData;
			end if;
		end if;
	end if;
End Process p_rSerData;


----------------------------------------------------------------------------------
-- FiFo Read Enable State Machine
----------------------------------------------------------------------------------

p_FiFo_state : Process (Clk) Is
Begin
	if( rising_edge(Clk) ) then
		if( RstB='0' ) then
			ffReadEN <= "00";
		else
			ffReadEN(1) <= ffReadEN(0);
			if( cFiFo_State = fRead ) then
				ffReadEN(0) <= '1';
			else
				ffReadEN(0) <= '0';
			end if;
		end if;
	end if;
End Process p_FiFo_state;

p_FiFo_ReadData : Process (Clk) Is
Begin
	if( rising_edge(Clk) ) then
		if( RstB='0' ) then
			cFiFo_State <= fIdle;
		else
			case cFiFo_State is
				when fIdle =>
					if( TxFfEmpty = '0' ) then
						cFiFo_State <= fRead;
					else
						cFiFo_State <= fIdle;
					end if;
				when fRead =>
					cFiFo_State <= fwrite;
				when fwrite =>
					cFiFo_State <= fStop;
				when fStop =>
					if( SerEnd = '1' ) then
						cFiFo_State <= fIdle;
					else
						cFiFo_State <= fStop;
					end if;
			end case;
		end if;
	end if;
End Process p_FiFo_ReadData;



----------------------------------------------------------------------------------
-- DFF 
----------------------------------------------------------------------------------

	
End Architecture rtl;