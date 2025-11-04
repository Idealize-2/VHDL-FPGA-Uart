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
	type State is (stldle,stReadReq,stWrData,stWtEnd);
	signal rState : State;

	-- FiFo Read State
	-- type fState is (fIdle,fRead,fwrite,fStop); 
	-- signal cFiFo_State : fState;

	signal rTxFfRdEn : std_logic_vector (1 downto 0);

	-- Baudrate Cnt/End
	signal rBaudCnt : std_logic_vector(9 downto 0);
	signal rBaudEnd : std_logic;

	-- rSerData
	signal rSerData : std_logic_vector(9 downto 0); -- 1 start, 8 data, 1 stop
	signal rDataCnt : std_logic_vector(3 downto 0); -- 8 bits data
	-- signal SerEnd : std_logic;

Begin

----------------------------------------------------------------------------------
-- Output assignment
----------------------------------------------------------------------------------
SerDataOut <= rSerData(0); 
TxFfRdEn <= rTxFfRdEn(0);

----------------------------------------------------------------------------------
-- State Machine
----------------------------------------------------------------------------------
u_Statre_Machine : Process( Clk ) is
Begin
	if rising_edge( Clk ) then
		if RstB = '0' then
			rState <= stldle;
		else
			case rState is
				when stldle =>
					if TxFfEmpty = '0' then
						rState <= stReadReq;
					else
						rState <= stldle;
					end if;
					
				when stReadReq =>
					rState <= stWrData;
					
				when stWrData =>
					if( rTxFfRdEn(1) = '1' ) then
						rState <= stWtEnd;
					else
						rState <= stWrData;
					end if;
					
				when stWtEnd =>
					if (rDataCnt = "1001" and rBaudEnd = '1') then
						rState <= stldle;
					else
						rState <= stWtEnd;
					end if;
					
				when others =>
					rState <=  stldle;
			end case;
		end if;
	end if;
End Process u_Statre_Machine;

----------------------------------------------------------------------------------
-- BaudRate Count/End
----------------------------------------------------------------------------------
u_BaudCnt : Process( Clk ) is
Begin
	if rising_edge( Clk ) then
		if RstB = '0' then
			rBaudCnt <= C_BAUD_CNT;
		else
			if rState = stWtEnd then
				if rBaudCnt = 1 then
					rBaudCnt <= C_BAUD_CNT;
					rBaudEnd <= '1';
				else
					rBaudCnt <= rBaudCnt - 1;
					rBaudEnd <= '0';
				End if;
			else
				
			end if;
		end if;
	end if;
End Process u_BaudCnt;



----------------------------------------------------------------------------------
-- Read Serial Data
----------------------------------------------------------------------------------
u_SerData : Process( Clk ) is
Begin
	if rising_edge( Clk ) then
		if RstB = '0' then
			rSerData <= (others => '1');
		else
			if rState = stWrData and rTxFfRdEn(1) = '1' then
				-- Load Data
				rSerData <= '1' & TxFfRdData & '0'; -- Start Bit
			elsif rBaudEnd = '1' then
				rSerData(9 downto 0) <= '1' &  rSerData(9 downto 1);
			else
				rSerData <= rSerData;
			end if;
		end if;
	end if;
End Process u_SerData;

u_SerDataCnt : Process( Clk ) is
Begin
	if rising_edge( Clk ) then
		if RstB = '0' then
			rDataCnt <= (others => '0');
		else
			if rState = stReadReq then
				rDataCnt <= (others => '0');
			else
				if rBaudEnd = '1' then
					rDataCnt <= rDataCnt + 1;
				else
					rDataCnt <= rDataCnt;
				end if;
			end if;
		end if;
	end if;
End Process u_SerDataCnt;

----------------------------------------------------------------------------------
-- FiFo read Data
----------------------------------------------------------------------------------
u_TxFfRdEn : Process( Clk ) is
Begin
	if rising_edge( Clk ) then
		if RstB = '0' then
			rTxFfRdEn <= "00";
		else
			rTxFfRdEn(1) <= rTxFfRdEn(0);
			if rState = stReadReq then
				rTxFfRdEn(0) <= '1';
			else
				rTxFfRdEn(0) <= '0';
			end if;
		end if;
	end if;
End Process u_TxFfRdEn;






----------------------------------------------------------------------------------
-- DFF 
----------------------------------------------------------------------------------

	
End Architecture rtl;