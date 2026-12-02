library ieee;
use ieee.std_logic_1164.all;


entity D_PCReg_32 is
    generic(n: natural := 32);
    port(
        clk, rst: in std_logic;
        d: in std_logic_vector(n-1 downto 0);
        q: out std_logic_vector(n-1 downto 0)
    );  
end entity;

architecture behaviour of D_PCReg_32 is
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then -- synch reset
                q <= (others => '0');
            else
                q <= d;
            end if;
        end if;
    end process;
end architecture;