----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    13:12:23 10/21/2025 
-- Design Name: 
-- Module Name:    add16b - Behavioral 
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

entity add16b is
    Port ( A16 : in  STD_LOGIC_VECTOR (15 downto 0);
           B16 : in  STD_LOGIC_VECTOR (15 downto 0);
           CIN_16 : in  STD_LOGIC;
           S16 : out  STD_LOGIC_VECTOR (15 downto 0);
           COUT_16 : out  STD_LOGIC);
end add16b;

architecture Behavioral of add16b is

signal cout1, cout2, cout3 : std_logic;

component add4b is
    Port ( A4 : in  STD_LOGIC_vector(3 downto 0);
           B4 : in  STD_LOGIC_vector(3 downto 0);
           CIN_4 : in  STD_LOGIC;
           S4 : out  STD_LOGIC_vector(3 downto 0);
           COUT_4 : out  STD_LOGIC);
end component;

begin
add1: add4b port map (A16(3 downto 0) ,B16(3 downto 0),CIN_16, S16(3 downto 0),cout1);
add2: add4b port map (A16(7 downto 4) ,B16(7 downto 4),cout1,S16(7 downto 4),cout2);
add3: add4b port map (A16(11 downto 8) ,B16(11 downto 8),cout2,S16(11 downto 8),cout3);
add4: add4b port map (A16(15 downto 12) ,B16(15 downto 12),cout3,S16(15 downto 12),COUT_16);

end Behavioral;

