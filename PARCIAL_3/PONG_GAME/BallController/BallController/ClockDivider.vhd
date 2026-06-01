----------------------------------------------------------------------------------
-- Divisor de reloj
-- Disor de reloj para multiples frecuencias
-- Frecuencia de entrada 50Mhz
-- Frecuencias de salida:
-- clock_25MHz   
-- clock_1MHz    
-- clock_100KHz  
-- clock_10KHz   
-- clock_1KHz    
-- clock_100Hz   
-- clock_10Hz    
-- clock_1Hz     

----------------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

entity ClockDivider is

	 --clockIn: in std_logic;
    --clockOut: out std_logic
			 
	PORT(
			clock_50Mhz   : IN  STD_LOGIC;
			clock_25MHz   : OUT STD_LOGIC;
			clock_1MHz    : OUT STD_LOGIC;
			clock_100KHz  : OUT STD_LOGIC;
			clock_10KHz   : OUT STD_LOGIC;
			clock_1KHz    : OUT STD_LOGIC;
			clock_100Hz   : OUT STD_LOGIC;
			clock_10Hz    : OUT STD_LOGIC;
			clock_1Hz     : OUT STD_LOGIC
	);
			 
			 
end ClockDivider;

architecture Behavioral of ClockDivider is
  -- Contadores
	SIGNAL count_1Mhz : STD_LOGIC_VECTOR(5 DOWNTO 0);

	SIGNAL count_100Khz, count_10Khz, count_1Khz : STD_LOGIC_VECTOR(2 DOWNTO 0);
	SIGNAL count_100hz, count_10hz, count_1hz : STD_LOGIC_VECTOR(2 DOWNTO 0);

	-- Señales internas
	SIGNAL clock_25MHz_int : STD_LOGIC := '0';

	SIGNAL clock_1Mhz_int, clock_100Khz_int,
	       clock_10Khz_int, clock_1Khz_int : STD_LOGIC := '0';

	SIGNAL clock_100hz_int,
	       clock_10Hz_int,
	       clock_1Hz_int : STD_LOGIC := '0';

BEGIN

	------------------------------------------------------------------
	-- DIVISOR 50 MHz -> 25 MHz
	-- Divide entre 2
	------------------------------------------------------------------
	PROCESS(clock_50Mhz)
	BEGIN
		IF rising_edge(clock_50Mhz) THEN
			clock_25MHz_int <= NOT clock_25MHz_int;
		END IF;
	END PROCESS;

	clock_25MHz <= clock_25MHz_int;

	------------------------------------------------------------------
	-- DIVISOR 50 MHz -> 1 MHz
	-- Divide entre 50
	------------------------------------------------------------------
	PROCESS
	BEGIN

		WAIT UNTIL clock_50Mhz'EVENT AND clock_50Mhz = '1';

		IF count_1Mhz < 49 THEN
			count_1Mhz <= count_1Mhz + 1;
		ELSE
			count_1Mhz <= "000000";
		END IF;

		IF count_1Mhz < 25 THEN
			clock_1Mhz_int <= '0';
		ELSE
			clock_1Mhz_int <= '1';
		END IF;

		clock_1MHz   <= clock_1Mhz_int;
		clock_100KHz <= clock_100Khz_int;
		clock_10KHz  <= clock_10Khz_int;
		clock_1KHz   <= clock_1Khz_int;
		clock_100Hz  <= clock_100hz_int;
		clock_10Hz   <= clock_10Hz_int;
		clock_1Hz    <= clock_1Hz_int;

	END PROCESS;

	------------------------------------------------------------------
	-- 1 MHz -> 100 KHz
	------------------------------------------------------------------
	PROCESS
	BEGIN

		WAIT UNTIL clock_1Mhz_int'EVENT AND clock_1Mhz_int = '1';

		IF count_100Khz /= 4 THEN
			count_100Khz <= count_100Khz + 1;
		ELSE
			count_100Khz <= "000";
			clock_100Khz_int <= NOT clock_100Khz_int;
		END IF;

	END PROCESS;

	------------------------------------------------------------------
	-- 100 KHz -> 10 KHz
	------------------------------------------------------------------
	PROCESS
	BEGIN

		WAIT UNTIL clock_100Khz_int'EVENT AND clock_100Khz_int = '1';

		IF count_10Khz /= 4 THEN
			count_10Khz <= count_10Khz + 1;
		ELSE
			count_10Khz <= "000";
			clock_10Khz_int <= NOT clock_10Khz_int;
		END IF;

	END PROCESS;

	------------------------------------------------------------------
	-- 10 KHz -> 1 KHz
	------------------------------------------------------------------
	PROCESS
	BEGIN

		WAIT UNTIL clock_10Khz_int'EVENT AND clock_10Khz_int = '1';

		IF count_1Khz /= 4 THEN
			count_1Khz <= count_1Khz + 1;
		ELSE
			count_1Khz <= "000";
			clock_1Khz_int <= NOT clock_1Khz_int;
		END IF;

	END PROCESS;

	------------------------------------------------------------------
	-- 1 KHz -> 100 Hz
	------------------------------------------------------------------
	PROCESS
	BEGIN

		WAIT UNTIL clock_1Khz_int'EVENT AND clock_1Khz_int = '1';

		IF count_100hz /= 4 THEN
			count_100hz <= count_100hz + 1;
		ELSE
			count_100hz <= "000";
			clock_100hz_int <= NOT clock_100hz_int;
		END IF;

	END PROCESS;

	------------------------------------------------------------------
	-- 100 Hz -> 10 Hz
	------------------------------------------------------------------
	PROCESS
	BEGIN

		WAIT UNTIL clock_100hz_int'EVENT AND clock_100hz_int = '1';

		IF count_10hz /= 4 THEN
			count_10hz <= count_10hz + 1;
		ELSE
			count_10hz <= "000";
			clock_10Hz_int <= NOT clock_10Hz_int;
		END IF;

	END PROCESS;

	------------------------------------------------------------------
	-- 10 Hz -> 1 Hz
	------------------------------------------------------------------
	PROCESS
	BEGIN

		WAIT UNTIL clock_10Hz_int'EVENT AND clock_10Hz_int = '1';

		IF count_1hz /= 4 THEN
			count_1hz <= count_1hz + 1;
		ELSE
			count_1hz <= "000";
			clock_1Hz_int <= NOT clock_1Hz_int;
		END IF;

	END PROCESS;
end Behavioral;
