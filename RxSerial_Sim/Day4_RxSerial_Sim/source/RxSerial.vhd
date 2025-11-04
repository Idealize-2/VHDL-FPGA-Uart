library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.STD_LOGIC_ARITH.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

Entity RxSerial Is
Port(
	RstB		: in	std_logic;
	Clk			: in	std_logic;
	
	SerDataIn	: in	std_logic;
	
	RxFfFull	: in	std_logic;
	RxFfWrData	: out	std_logic_vector( 7 downto 0 );
	RxFfWrEn	: out	std_logic
);
End Entity RxSerial;

Architecture rtl Of RxSerial Is

----------------------------------------------------------------------------------
-- Constant declaration
----------------------------------------------------------------------------------
	constant C_SAMPING_BAUD_CNT : std_logic_vector(9 downto 0) := "1101100100"; --868 for 115200 with 100MHz clock
	constant C_HALF_BAUD_CNT : std_logic_vector(9 downto 0) := "0110110010"; --434 for 115200 with 100MHz clock

----------------------------------------------------------------------------------
-- Signal declaration
----------------------------------------------------------------------------------
	type State is (stIdle, stDataTrigger,stReading,stWriting);	
	signal rState : State;
	-- Baudrate Cnt/End
	signal rBaudCnt : std_logic_vector(9 downto 0);
	signal rBaudEnd : std_logic;
	
	signal storeData	: std_logic_vector(8 downto 0);
	signal dataCnt		: std_logic_vector(3 downto 0);


	-- rSerData from TX
	signal	rSerDataIn	: std_logic;
	signal  rRxFfWrData : std_logic_vector(7 downto 0);
	signal 	rRxFfFull   : std_logic;
	signal	rRxFfWrEn   : std_logic;

Begin

RxFfWrEn 	<= rRxFfWrEn;
RxFfWrData	<= rRxFfWrData;
----------------------------------------------------------------------------------
-- Counter for Baudrate
----------------------------------------------------------------------------------

	u_BaudCnt : Process( Clk ) is
	Begin
		if( rising_edge(Clk)) then
			if RstB = '0' then
				rBaudCnt <= (others => '0');
			else
				if( rState = stDataTrigger or rState = stReading ) then
					if( (rState = stDataTrigger or dataCnt = 9) and rBaudCnt = C_HALF_BAUD_CNT) then
						rBaudCnt <= (others => '0');
						rBaudEnd <= '1';
					elsif ( rBaudCnt = C_SAMPING_BAUD_CNT  ) then
						rBaudCnt <= (others => '0');
						rBaudEnd <= '1';
					else
						rBaudCnt <= rBaudCnt + 1;
						rBaudEnd <= '0';
					end if;	
				else
					rBaudCnt <= (others => '0');
					rBaudEnd <= '0';
				end if;
			end if;
		end if;
	End Process u_BaudCnt;

	u_storeData : Process( Clk ) is
	Begin
		if (rising_edge(Clk)) then
			if RstB = '0' then
				storeData <= (others => '0');
				dataCnt <= (others => '0');
			else
				if rState = stReading and rBaudEnd = '1' then
					storeData <= storeData(7 downto 0) & rSerDataIn;
					dataCnt <= dataCnt + 1;
				elsif rState = stIdle then
					storeData <= (others => '0');
					dataCnt <= (others => '0');
				end if;
			end if;
		end if;
	end Process u_storeData;

----------------------------------------------------------------------------------
-- Output assignment
----------------------------------------------------------------------------------

	u_State_Machine : Process( Clk ) is
	Begin
		if( rising_edge(Clk)) then
			if(RstB = '0') then
				rState <= stIdle;
				rRxFfWrEn <= '0';
			else
				case rState is
					when stIdle =>
						if( rSerDataIn = '0' ) then -- Start bit detected
							rState <= stDataTrigger;
						else
							rState <= stIdle;
						end if;
						
					when stDataTrigger =>
						if( rBaudEnd = '1' ) then
							rState <= stReading;
						else
							rState <= stDataTrigger;
						end if;
						
					when stReading =>
						if( dataCnt = "1001" and rBaudEnd = '1') then -- got all 9 bits Data include stop bit
							if( rRxFfFull = '1' or storeData(0) = '0') then
								rState <= stIdle;
							else
								rRxFfWrData <= storeData(8 downto 1); -- exclude stop bit
								rRxFfWrEn <= '1';
								rState <= stWriting;		
							end if;
						else
							rState <= stReading;
						end if;

					when stWriting =>
						rRxFfWrEn <= '0';
						rState <= stIdle;

				end case;
			end if;
		else

		end if;
	end Process u_State_Machine;

----------------------------------------------------------------------------------
-- DFF 
----------------------------------------------------------------------------------

	u_rSerDataIn : Process (Clk) Is
	Begin
		if ( rising_edge(Clk) ) then
			if( RstB = '0' ) then
				rSerDataIn		<= '1';
				rRxFfFull 		<= '0';
			else

				rSerDataIn	<= SerDataIn;
				rRxFfFull 	<= RxFfFull;
				
			end if;
		end if;
	End Process u_rSerDataIn;

	
End Architecture rtl;