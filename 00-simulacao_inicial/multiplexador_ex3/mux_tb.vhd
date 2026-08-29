library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux_tb is
end entity mux_tb;

architecture RTL of mux_tb is

    constant N_tb : integer := 4;

    -- Entradas compartilhadas pelos dois MUX
    signal mux_in_a_tb, mux_in_b_tb : unsigned(N_tb-1 downto 0);
    signal mux_sel_tb : std_logic;

    -- Saídas individuais de cada MUX
    signal mux_out_with_select_tb : unsigned(N_tb-1 downto 0);
    signal mux_out_when_else_tb   : unsigned(N_tb-1 downto 0);


begin

    -- Instância 1: MUX utilizando WITH SELECT
    mux_with_select_inst : entity work.mux_with_select

        generic map(
            N => N_tb
        )
        port map(
            mux_in_a => mux_in_a_tb,
            mux_in_b => mux_in_b_tb,
            mux_sel  => mux_sel_tb,
            mux_out  => mux_out_with_select_tb
        );


    -- Instância 2: MUX utilizando WHEN ELSE
    mux_when_else_inst : entity work.mux_when_else

        generic map(
            N => N_tb
        )
        port map(
            mux_in_a => mux_in_a_tb,
            mux_in_b => mux_in_b_tb,
            mux_sel  => mux_sel_tb,
            mux_out  => mux_out_when_else_tb
        );


    -- Valores fixos nas entradas (são compartilhadas entre MUXes)
    mux_in_a_tb <= to_unsigned(2, mux_in_a_tb'length),  to_unsigned(9, mux_in_a_tb'length) after 20 ns;
    mux_in_b_tb <= to_unsigned(4, mux_in_b_tb'length),  to_unsigned(3, mux_in_a_tb'length) after 14 ns;


    -- Processo de teste
    p0_mux : process is

    begin

        -- Deve selecionar mux_in_b
        mux_sel_tb <= '1';

        wait for 10 ns;

        -- Deve selecionar mux_in_a
        mux_sel_tb <= '0';
        wait for 10 ns;

        -- Deve selecionar mux_in_b
        mux_sel_tb <= 'X';

        wait for 10 ns;

        wait;

    end process p0_mux;


end architecture RTL;