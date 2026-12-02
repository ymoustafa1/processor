library ieee;
use ieee.std_logic_1164.all;

package NPC_Package is

    component D_PCReg_32 is
        generic(n: natural := 32);
        port(
            clk, rst: in std_logic;
            d: in std_logic_vector(n-1 downto 0);
            q: out std_logic_vector(n-1 downto 0)
        );  
    end component;
    
    component MUX2 is
        generic(n: natural := 32);
        port(
            I0, I1: in std_logic_vector(n-1 downto 0);
            read_sel: in std_logic;
            data: out std_logic_vector(n-1 downto 0)
        );
    end component;
end package;