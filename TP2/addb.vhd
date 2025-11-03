----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    06:34:52 10/10/2025 
-- Design Name: 
-- Module Name:    addb - Behavioral 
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

entity addb is
    generic (tp_proj : time := 0 ns);
    Port ( A : in  STD_LOGIC;
           B : in  STD_LOGIC;
           CY_IN : in  STD_LOGIC;
           S : out  STD_LOGIC;
           CY_OUT : out  STD_LOGIC);
end addb;

architecture Behavioral of addb is

begin

S <= A xor B xor CY_IN after tp_proj;
CY_OUT <=(A AND B) or(A AND CY_IN) OR (B AND CY_IN) after tp_proj*2;

end Behavioral;

