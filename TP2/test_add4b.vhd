--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   09:27:40 10/10/2025
-- Design Name:   
-- Module Name:   /home/ise/PartageVM/Partage/TP0/TP1/test_add4b.vhd
-- Project Name:  TP1
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: add4b
-- 
-- Dependencies:
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
-- Notes: 
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation 
-- simulation model.
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
ENTITY test_add4b IS
END test_add4b;
 
ARCHITECTURE behavior OF test_add4b IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT add4b
    PORT(
         A4 : IN  std_logic_vector(3 downto 0);
         B4 : IN  std_logic_vector(3 downto 0);
         CIN_4 : IN  std_logic;
         S4 : OUT  std_logic_vector(3 downto 0);
         COUT_4 : OUT  std_logic
        );
    END COMPONENT;
	 
    COMPONENT  CLOCK is
 generic(DEMI_PERIODE : time);
 port (SORTIE : out std_logic);
end COMPONENT;
	 
	 COMPONENT gene 
	 generic(val_init,val_fin,increment:integer; delta_t:time); 
	 PORT( 
		sortie:out std_logic_vector(3 downto 0)
	 );
	 END COMPONENT;
    

   --Inputs
   signal A4 : std_logic_vector(3 downto 0) := (others => '0');
   signal B4 : std_logic_vector(3 downto 0) := (others => '0');
   signal CIN_4 : std_logic := '0';


 	--Outputs
   signal S4 : std_logic_vector(3 downto 0);
   signal COUT_4 : std_logic;
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 
 
   
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
	
		
   uut: add4b PORT MAP (
          A4 => A4,
          B4 => B4,
          CIN_4 => CIN_4,
          S4 => S4,
          COUT_4 => COUT_4
        );
		  
	--PROCESS
	--BEGIN
	--WAIT UNTIL  clk = '1';
	
	--A4<="0000" after 0 ns,"0010" after 20 ns,"0100" after 40 ns,"0110" after 60 ns,"1000" after 80 ns,"1010" after 100 ns,"1100" after 1200 ns,"1110" after 1400 ns;
   --B4<="0000" after 0 ns,"0011" after 30 ns,"0101" after 50 ns,"0111" after 70 ns,"1001" after 90 ns,"1011" after 110 ns,"1101" after 1300 ns,"1111" after 1500 ns;
   --CIN_4<='0' after 0 ns, '1' after 750 ns;

	clk : CLOCK generic map (2560 ns) PORT MAP (CIN_4);
	gene1 : gene generic map (0,15,1,10 ns) PORT MAP (A4);
	gene2 : gene generic map (0,15,1,160 ns) PORT MAP (B4);
END;
