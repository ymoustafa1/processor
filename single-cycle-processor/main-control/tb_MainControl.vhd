library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity tb_MainControl is
end entity;

architecture behaviour of tb_MainControl is
signal Opcode :  STD_LOGIC_VECTOR(5 downto 0);
signal RegDst :  STD_LOGIC;
signal  Jump :  STD_LOGIC;
signal  Branch :   STD_LOGIC;
signal MemRead :  STD_LOGIC;
signal MemtoReg :  STD_LOGIC;
signal ALUOp :  STD_LOGIC_VECTOR(1 downto 0);
signal MemWrite : STD_LOGIC;
signal ALUSrc : STD_LOGIC;
signal RegWrite: STD_LOGIC;

begin
uut : entity work.MainControl port map (
    Opcode => Opcode,
    RegDst => RegDst,
    Jump => Jump,
    Branch => Branch,
    MemRead => MemRead,
    MemtoReg => MemtoReg,
    ALUOp => ALUOp,
    MemWrite => MemWrite,
    ALUSrc => ALUSrc,
    RegWrite => RegWrite
    );

stim_proc : process 
    begin 
        wait for 100 ns ;
        Opcode<= "000000" ; wait for 100 ns ; 
        Opcode <= "100011" ;wait for 100 ns ;
        Opcode <= "101011"; wait for 100 ns ; 
        Opcode <= "000100";wait for 100 ns ; 
        Opcode <= "000010";wait for 100 ns ;
        Opcode<="111111";wait for 100 ns ;
        Opcode<="000000"; wait for 100 ns ;
        wait;
    end process;

end architecture;