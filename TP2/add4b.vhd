----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    07:58:45 10/10/2025 
-- Design Name: 
-- Module Name:    add4b - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity add4b is
	     Port ( A4 : in  STD_LOGIC_VECTOR (3 downto 0);
           B4 : in  STD_LOGIC_VECTOR (3 downto 0);
           CIN_4 : in  STD_LOGIC;
           S4 : out  STD_LOGIC_VECTOR (3 downto 0);
           COUT_4 : out  STD_LOGIC);
end add4b;

architecture Behavioral of add4b is
signal cout1, cout2,cout3 : STD_LOGIC;
 
component addb is
	generic (tp_proj : time := 0 ns);
	PORT(
	  A : in  STD_LOGIC;
	  B : in  STD_LOGIC;
	  CY_IN : in  STD_LOGIC;
	  S : out  STD_LOGIC;
	  CY_OUT : out  STD_LOGIC
	);
end component;

begin
	P0B: addb
	PORT map(A4(0),B4(0),CIN_4,S4(0), cout1);

	P1B: addb
	PORT map(A4(1),B4(1),cout1,S4(1),cout2);
	
	P2B: addb
	PORT map(A4(2), B4(2), cout2,S4(2),cout3);
		
	P3B: addb
	PORT map(A4(3), B4(3), cout3, S4(3),COUT_4);

end Behavioral;

