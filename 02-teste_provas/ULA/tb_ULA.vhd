library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_ULA is
end entity tb_ULA;

architecture RTL of tb_ULA is

    constant N_tb : integer := 8;

    signal A_tb, B_tb : unsigned(N_tb-1 downto 0);
    signal sel_tb: std_logic_vector(2 downto 0);
    signal clk_tb : std_logic;
    signal rst_n_tb : std_logic;
    signal resultado_tb : unsigned(N_tb-1 downto 0);
    signal zero_tb : std_logic;
    signal overflow_tb : std_logic;

    
begin
    ULA_inst : entity work.ULA
        generic map(
            N => N_tb
        )
        port map(
            A         => A_tb,
            B         => B_tb,
            sel       => sel_tb,
            clk       => clk_tb,
            rst_n     => rst_n_tb,
            resultado => resultado_tb,
            zero      => zero_tb,
            overflow  => overflow_tb
        );
    
    clockDriver : process
        constant period : time := 10 ns;
    begin
        clk_tb <= '0';
        wait for period / 2;
        clk_tb <= '1';
        wait for period / 2;
    end process clockDriver;
    
    p0_ULA : process
    begin
        -- valores iniciais
        rst_n_tb <= '0';
        sel_tb <= "000"; -- adição
        A_tb <= to_unsigned(5, N_tb);
        B_tb <= to_unsigned(4, N_tb);
        wait for 2 ns;


        rst_n_tb <= '1';
        -- Teste 1 - Soma
        -- resultado esperado 9.
        wait for 10 ns;
        sel_tb <= "001";
        B_tb <= to_unsigned(2, N_tb);
        -- Teste 2 - subtração
        -- resultado esperado 3.

        wait for 10 ns;
        sel_tb <= "010";
        A_tb <= "01010101";
        B_tb <= "10101010";
        -- Teste 3 - AND
        -- resultado espero "00000000", zero ativo.

        wait for 10 ns;
        sel_tb <= "011";
        -- Teste 4 - AND
        -- resultado espero "11111111".

        wait for 10 ns;
        sel_tb <= "100";
        -- Teste 5 - AND
        -- resultado espero "11111111".

        wait for 10 ns;
        sel_tb <= "000";
        A_tb <= "11111111";
        B_tb <= "00000001";
        -- Teste 6 - overflow
        -- resultado espero "00000000". e overflow = 1

        wait for 10 ns;

    end process p0_ULA;
    
end architecture RTL;
