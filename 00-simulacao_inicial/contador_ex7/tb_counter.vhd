library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_counter is

end entity tb_counter;

architecture RTL of tb_counter is
    -- definições das portas de teste bench
    constant N_tb : integer := 2;
    signal clk_tb : std_logic;
    signal aclr_n_tb : std_logic;
    signal count_out_tb : unsigned(N_tb-1 downto 0);
    
    
begin

    counter_inst : entity work.counter
        generic map(
            N => N_tb
        )
        port map(
            clk       => clk_tb,
            aclr_n    => aclr_n_tb,
            count_out => count_out_tb
        );
    
        clockDriver : process
            constant period : time := 10 ns;
        begin
            clk_tb <= '0';
            wait for period / 2;
            clk_tb <= '1';
            wait for period / 2;
        end process clockDriver;
        
        p0_counter : process is
        begin
            -- Inicialmente para limpar a saída
            aclr_n_tb <= '0';

            wait for 1 ns;
            aclr_n_tb <= '1';

            -- 1° caso, conta até 3 e reseta --> 30ns
            wait for 31 ns;
            aclr_n_tb <= '0';

            -- 2° caso, não conta nada mesmo com subida do clock, mostrando prioridade do aclr_n
            wait for 7 ns;
            aclr_n_tb <= '1';
            
            -- 3° caso, estoura contagem
            wait for 50 ns; --  contagem até 5

        end process p0_counter;
        
    
end architecture RTL;
