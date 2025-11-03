--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   06:46:06 10/10/2025
-- Design Name:   
-- Module Name:   /home/ise/PartageVM/Partage/TP0/TP1/test_addb.vhd
-- Project Name:  TP1
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: addb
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
 
ENTITY test_addb IS
END test_addb;
 
ARCHITECTURE behavior OF test_addb IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT addb
    PORT(
         A : IN  std_logic;
         B : IN  std_logic;
         CY_IN : IN  std_logic;
         S : OUT  std_logic;
         CY_OUT : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal A : std_logic := '0';
   signal B : std_logic := '0';
   signal CY_IN : std_logic := '0';

 	--Outputs
   signal S : std_logic;
   signal CY_OUT : std_logic;
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 

 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: addb PORT MAP (
          A => A,
          B => B,
          CY_IN => CY_IN,
          S => S,
          CY_OUT => CY_OUT
        );		  
		  
A <= '0' after 0 ns, '1' after 10 ns, '0' after 20 ns, '1' after 30 ns, '0' after 40 ns, '1' after 50 ns,'0' after 60 ns, '1' after 70 ns, '0' after 80 ns;
B <= '0' after 0 ns, '1' after 20 ns, '0' after 40 ns, '1' after 60 ns, '0' after 80 ns;
CY_IN <= '0' after 0 ns, '1' after 40 ns, '0' after 80 ns;
END;
