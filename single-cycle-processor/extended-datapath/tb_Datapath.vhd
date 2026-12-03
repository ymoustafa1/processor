
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_Datapath is
end tb_Datapath;

architecture Behavioral of tb_Datapath is

    signal CLK, RST : std_logic := '0';
    signal RegDst, ALUSrc : std_logic := '0';
    signal MemtoReg, RegWrite : std_logic := '0';

    signal Instr : std_logic_vector(31 downto 0)
        := (others => '0');

    signal ReadData : std_logic_vector(31 downto 0)
        := (others => '0');

    signal ALUOperation : std_logic_vector(3 downto 0)
        := (others => '0');

    signal ALUOut : std_logic_vector(31 downto 0);
    signal WriteData : std_logic_vector(31 downto 0);
    signal Zero : std_logic;

    signal test_number : integer := 0;
    signal test_done : std_logic := '0';

begin

    DUT : entity work.Datapath
        port map (
            CLK          => CLK,
            RST          => RST,
            RegDst       => RegDst,
            ALUSrc       => ALUSrc,
            MemtoReg     => MemtoReg,
            RegWrite     => RegWrite,
            Instr        => Instr,
            ReadData     => ReadData,
            ALUOperation => ALUOperation,
            ALUOut       => ALUOut,
            WriteData    => WriteData,
            Zero         => Zero
        );

    stimulus : process

        -- Control bit order:
        -- RegDst, ALUSrc, MemtoReg, RegWrite, RST

        procedure run_test (
            test_name : in string;
            instruction : in std_logic_vector(31 downto 0);
            controls : in std_logic_vector(4 downto 0);
            operation : in std_logic_vector(3 downto 0);
            memory_data : in std_logic_vector(31 downto 0);
            expected_alu : in std_logic_vector(31 downto 0);
            check_write : in boolean := false;
            expected_write : in std_logic_vector(31 downto 0)
                := (others => '0')
        ) is
        begin

            test_number <= test_number + 1;

            CLK <= '0';

            Instr <= instruction;

            RegDst   <= controls(4);
            ALUSrc   <= controls(3);
            MemtoReg <= controls(2);
            RegWrite <= controls(1);
            RST      <= controls(0);

            ALUOperation <= operation;
            ReadData <= memory_data;

            -- Allow combinational signals to settle
            wait for 10 ns;

            -- Check ALU result
            assert ALUOut = expected_alu
                report test_name & ": ALUOut FAILED"
                severity failure;

            -- Check Zero flag
            if expected_alu = x"00000000" then

                assert Zero = '1'
                    report test_name & ": Zero FAILED"
                    severity failure;

            else

                assert Zero = '0'
                    report test_name & ": Zero FAILED"
                    severity failure;

            end if;

            -- Check data sent to Data Memory
            if check_write then

                assert WriteData = expected_write
                    report test_name & ": WriteData FAILED"
                    severity failure;

            end if;

            -- Rising edge: register write occurs here
            CLK <= '1';
            wait for 10 ns;

            CLK <= '0';
            wait for 10 ns;

            report test_name & " PASSED"
                severity note;

        end procedure;

    begin

        -- TEST 1: lw $s0, 0($zero)
        -- Initialize $s0 = 100

        run_test(
            "Test 1: Initialize s0",
            x"8C100000", "01110", "0010",
            x"00000064", x"00000000"
        );

        -- TEST 2: lw $t0, 12($s0)
        -- Address = 100 + 12 = 112
        -- Memory returns 75

        run_test(
            "Test 2: LW positive offset",
            x"8E08000C", "01110", "0010",
            x"0000004B", x"00000070"
        );

        -- TEST 3: lw $t1, -8($s0)
        -- Address = 100 - 8 = 92
        -- Memory returns 25

        run_test(
            "Test 3: LW negative offset",
            x"8E09FFF8", "01110", "0010",
            x"00000019", x"0000005C"
        );

        -- TEST 4: add $t2, $t0, $t1
        -- 75 + 25 = 100

        run_test(
            "Test 4: ADD",
            x"01095020", "10010", "0010",
            x"DEADBEEF", x"00000064"
        );

        -- TEST 5: sub $t3, $t0, $t1
        -- 75 - 25 = 50

        run_test(
            "Test 5: SUB",
            x"01095822", "10010", "0110",
            x"DEADBEEF", x"00000032"
        );

        -- TEST 6: and $t4, $t0, $t1

        run_test(
            "Test 6: AND",
            x"01096024", "10010", "0000",
            x"DEADBEEF", x"00000009"
        );

        -- TEST 7: or $t5, $t0, $t1

        run_test(
            "Test 7: OR",
            x"01096825", "10010", "0001",
            x"DEADBEEF", x"0000005B"
        );

        -- TEST 8: nor $t6, $t0, $t1

        run_test(
            "Test 8: NOR",
            x"01097027", "10010", "1100",
            x"DEADBEEF", x"FFFFFFA4"
        );

        -- TEST 9: slt $t7, $t1, $t0
        -- 25 < 75, therefore result = 1

        run_test(
            "Test 9: SLT",
            x"0128782A", "10010", "0111",
            x"DEADBEEF", x"00000001"
        );

        -- TEST 10: sw $t2, -8($s0)
        -- Address = 92
        -- WriteData = 100

        run_test(
            "Test 10: SW and ADD write-back",
            x"AE0AFFF8", "01100", "0010",
            x"00000000", x"0000005C",
            true, x"00000064"
        );

        -- TEST 11: beq $t2, $s0
        -- 100 - 100 = 0
        -- Zero = 1

        run_test(
            "Test 11: BEQ equal",
            x"11500001", "10000", "0110",
            x"00000000", x"00000000"
        );

        -- TEST 12: beq $t3, $t1
        -- 50 - 25 = 25
        -- Zero = 0

        run_test(
            "Test 12: BEQ unequal",
            x"11690001", "10000", "0110",
            x"00000000", x"00000019"
        );

        -- TEST 13: Attempt to overwrite t0
        -- RegWrite = 1, RST = 1
        -- Writing must be blocked

        run_test(
            "Test 13: Reset write attempt",
            x"8C080000", "01111", "0010",
            x"000003E7", x"00000000"
        );

        -- TEST 14: Verify t0 is still 75

        run_test(
            "Test 14: Reset protection",
            x"AE080000", "01100", "0010",
            x"00000000", x"00000064",
            true, x"0000004B"
        );

        -- TEST 15: Attempt to overwrite t1
        -- RegWrite = 0, RST = 0

        run_test(
            "Test 15: Disabled write attempt",
            x"8C090000", "01100", "0010",
            x"000003E7", x"00000000"
        );

        -- TEST 16: Verify t1 is still 25

        run_test(
            "Test 16: RegWrite protection",
            x"AE090004", "01100", "0010",
            x"00000000", x"00000068",
            true, x"00000019"
        );

        -- TEST 17: Attempt to write 999 into zero

        run_test(
            "Test 17: Zero register write attempt",
            x"8C000000", "01110", "0010",
            x"000003E7", x"00000000"
        );

        -- TEST 18: Verify zero register
        -- add $t4, $zero, $zero

        run_test(
            "Test 18: Zero register protection",
            x"00006020", "10010", "0010",
            x"00000000", x"00000000",
            true, x"00000000"
        );

        test_done <= '1';

        report "ALL 18 TESTS PASSED"
            severity note;

        wait for 10 ns;
        wait;

    end process;

end Behavioral;
