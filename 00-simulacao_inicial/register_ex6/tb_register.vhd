library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_register is
end entity tb_register;

architecture RTL of tb_register is
    signal clk_tb : std_logic;
    signal sclr_n_tb : std_logic;
    signal clk_ena_tb : std_logic;
    signal data_in_tb : std_logic_vector(15 downto 0);
    signal data_out_tb : std_logic_vector(15 downto 0);

begin
    registrador_inst : entity work.registrador
        port map(
            clk  => clk_tb,
            sclr_n => sclr_n_tb,
            clk_ena => clk_ena_tb,
            data_in => data_in_tb,
            data_out => data_out_tb
        );
    
    clockDriver : process
        constant period : time := 10 ns;
        begin
            clk_tb <= '0';
            wait for period / 2;
            clk_tb <= '1';
            wait for period / 2;
        end process clockDriver;

    p0_registrador : process 
    begin

        -- TESTE 1: CLEAR
        sclr_n_tb  <= '0';
        clk_ena_tb <= '1';
        data_in_tb <= "0101010101010101";
        -- Esperado:
        -- data_out = "0000000000000000"
        wait for 10 ns;
        

        -- TESTE 2: REGISTRAR DADO
        sclr_n_tb  <= '1';
        clk_ena_tb <= '1';
        data_in_tb <= "0101010101010101";
        -- Esperado:
        -- data_out = "0101010101010101"
        wait for 10 ns;

        -- TESTE 3: REGISTRAR OUTRO DADO
        data_in_tb <= "1010101010101010";
        -- Esperado:
        -- data_out = "1010101010101010"
        wait for 10 ns;

        -- TESTE 4: CLK_ENA DESABILITADO
        clk_ena_tb <= '0';
        data_in_tb <= "1111111111111111";
        -- Esperado:
        -- data_out continua igual a anterior:
        -- "1010101010101010"
        wait for 10 ns;

        -- TESTE 5: CLK_ENA HABILITADO NOVAMENTE
        clk_ena_tb <= '1';
        -- Esperado:
        -- data_out = "1111111111111111"
        wait for 10 ns;

        -- TESTE 6: PRIORIDADE DO CLEAR
        sclr_n_tb  <= '0';
        clk_ena_tb <= '1';
        data_in_tb <= "0011001100110011";
        -- Esperado reset total novamente:
        -- data_out = "0000000000000000"
        wait for 10 ns;


    end process p0_registrador;


end architecture RTL;
