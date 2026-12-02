library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity MUX2 is
    generic(n: natural := 32);
    port(
        read_sel : in std_logic;
        I0, I1 : in std_logic_vector(n-1 downto 0);
        data : out STD_LOGIC_VECTOR (n-1 downto 0 )
    );
end entity;

architecture behaviour of MUX2 is 
    begin
        data <= I0 when read_sel = '0' else I1;
end architecture;