-- Lucas Wollinger - PLD - IFSC 2026.2
-- Data: 13/09/2026

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mul_8x8 is
end entity tb_mul_8x8;

architecture RTL of tb_mul_8x8 is
        signal dataa_tb : unsigned(7 downto 0);
        signal datab_tb : unsigned(7 downto 0);
        signal start_tb : std_logic;
        signal reset_a_tb : std_logic;
        signal clk_tb : std_logic;
        signal done_flag_tb : std_logic;
        signal product8x8_out_tb : unsigned(15 downto 0);
        signal data_seg_tb : std_logic_vector(7 downto 0);

begin

    mul_8x8_inst : entity work.mul_8x8
        port map(
            dataa          => dataa_tb,
            datab          => datab_tb,
            start          => start_tb,
            reset_a        => reset_a_tb,
            clk            => clk_tb,
            done_flag      => done_flag_tb,
            product8x8_out => product8x8_out_tb,
            data_seg       => data_seg_tb
        );

    clockDriver : process
        constant period : time := 4 ns;
    begin
        clk_tb <= '0';
        wait for period / 2;

        clk_tb <= '1';
        wait for period / 2;
    end process;

    p0_mul_8x8 : process
    begin
        -- Estado inicial
        reset_a_tb <= '1';
        start_tb   <= '0';

        dataa_tb <= to_unsigned(255, dataa_tb'length);
        datab_tb <= to_unsigned(255, datab_tb'length);

        wait for 10 ns;

        -- Retira reset
        reset_a_tb <= '0';

        wait for 2 ns;

        start_tb <= '1';
        wait for 4 ns;
        start_tb <= '0';

        -- Espera a multiplicação terminar
        wait until done_flag_tb = '1';

        wait for 5 ns;

        dataa_tb <= to_unsigned(10, dataa_tb'length);
        datab_tb <= to_unsigned(8, datab_tb'length);

        wait for 5 ns;

        start_tb <= '1';
        wait for 4 ns;
        start_tb <= '0';

        -- Espera a multiplicação terminar
        wait until done_flag_tb = '1';

        wait for 10 ns;

        wait;
    end process;
    

end architecture RTL;
