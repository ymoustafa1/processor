library ieee;
use ieee.std_logic_1164.all;

entity tb_NextPC is
end entity;

architecture behaviour of tb_NextPC is

    signal clk: std_logic := '0';
    signal rst: std_logic := '1';
    signal branch: std_logic := '0';
    signal jump: std_logic := '0';
    signal zero: std_logic := '0';
    signal instruction: std_logic_vector(31 downto 0) := (others => '0');
    signal pc: std_logic_vector(31 downto 0) := (others => '0');
    constant clk_period: time := 100 ns;

begin
    uut: entity work.NextPC
        port map(
            CLK => clk,
            Branch => branch,
            Jump => jump,
            Zero => zero,
            RST => rst,
            Instr => instruction,
            PC => pc
        );

    clk_process : process
    begin
        for i in 1 to 6 loop
            clk <= '0';
            wait for clk_period/2;
            clk <= '1';
            wait for clk_period/2;
        end loop;
        wait;
    end process;
    -- rising edges 50, 150, 250, 350, 450, 550 ns
    stim_proc: process
    begin
        instruction <= x"00000000"; 
        --reset
        rst <= '1';
        branch <= '0';
        jump <= '0';
        zero <= '0';
        wait for 60 ns; -- 60 ns, pc=0

        --beq positive offset
        instruction <= x"00000004"; -- offset = 4
        rst <= '0';
        branch <= '1';
        zero <= '1';
        jump <= '0';
        wait for 100 ns; -- 160 ns, pc=20

        --beq negative offset
        instruction <= x"0000FFFC"; -- offset = -4
        branch <= '1';
        zero <= '1';
        jump <= '0';
        wait for 100 ns; -- 260 ns, pc=8

        --beq not equal
        instruction <= x"00000004"; -- offset = 4
        branch <= '1';
        zero <= '0';
        jump <= '0';
        wait for 100 ns; -- 360 ns, pc=12

        --jump
        instruction <= x"00000002";
        jump <= '1';
        branch <= '0';
        zero <= '0';
        wait for 100 ns; -- 460 ns, pc=8
    
        -- reset
        rst <= '1';
        wait for 100 ns; -- 560 ns, pc=0
        wait;
        
    end process;
end architecture;