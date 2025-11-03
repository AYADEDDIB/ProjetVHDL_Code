----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:33:01 10/30/2025 
-- Design Name: 
-- Module Name:    compteur - Behavioral 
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

entity compteur is
    Port ( 
		  clock : in  STD_LOGIC;
		  hoald : in  STD_LOGIC;
		  load_count : in  STD_LOGIC;
		  chargement : in  STD_LOGIC_VECTOR (7 downto 0);
		  load_limit : in  STD_LOGIC;
		  sel_limit : in  STD_LOGIC;
		  limite1 : in  STD_LOGIC_VECTOR (7 downto 0);
		  limite2 : in  STD_LOGIC_VECTOR (7 downto 0);
		  sortie : out  STD_LOGIC_VECTOR (7 downto 0);
		  overflow : out  STD_LOGIC
	 );
end compteur;

architecture Arch of compteur is
	signal compteur_value : std_logic_vector (7 downto 0) := "00000000";
	signal limite_active : std_logic_vector (7 downto 0);

begin
	process(clock)
	begin
		if rising_edge(clock) then
			if hold='1' then 
				compteur_value <= compteur_value;
			elsif load_count = '1' then
				compteur_value <= changement;
			else
				-- Conversion de compteur_value en unsigned afin d'effectuer l'addition
				if unsigned(compteur_value) = unsigned(limite_active) then
					compteur_value <= (others => '0');
					overflow <= '1';
				else
					-- Incrementer compteur_value de 1
					compteur_value <= std_logic_vector(unsigned(compteur_value)+1);
					overflow <= '0';
				end if;
			end if;
		end if;
	end process;
	
	process(load_limit, sel_limit,limite1, limite2)
	begin
		if load_limit = '1' then
			if sel_limit = '1' then
				limite_active <= limite1;
			else
				limite_active <= limite2;
			end if;
		end if;
	end process;

end Arch;
