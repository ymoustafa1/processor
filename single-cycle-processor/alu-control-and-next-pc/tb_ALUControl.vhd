library ieee;
use ieee.std_logic_1164.all;

entity tb_ALUControl is
end tb_ALUControl;

architecture behaviour of tb_ALUControl is
    signal ALUOp : std_logic_vector(1 downto 0);
    signal Funct : std_logic_vector(5 downto 0);
    signal ALUOperation : std_logic_vector(3 downto 0);
    signal ALUValid : std_logic;
begin
    uut: entity work.ALUControl
    port map(
        ALUOp => ALUOp, 
        Funct => Funct, 
        ALUValid=> ALUValid, 
        ALUOperation=>ALUOperation
        );

    stim: process
    begin
        ALUOp <= "00"; wait for 100 ns; -- lw/sw
        ALUOp <= "01"; wait for 100 ns; -- beq
        ALUOp <= "10"; -- R-format
        Funct <= "100000"; wait for 100 ns; -- add
        Funct <= "100010"; wait for 100 ns; -- sub
        Funct <= "100100"; wait for 100 ns; -- and
        Funct <= "100101"; wait for 100 ns; -- or
        Funct <= "100111"; wait for 100 ns; -- nor
        Funct <= "101010"; wait for 100 ns; -- slt
        Funct <= "000000"; wait for 100 ns; -- invalid funct(should add)
        ALUOp <= "11"; wait for 100 ns; -- invalid aluop(should add)
        wait;
    end process stim;
end architecture;