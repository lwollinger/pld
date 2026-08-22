-- test bench para testar o código
-- ele vai fazer o teste se ta funcionando, ele vai fazer as excitações do meu CI

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_adder is
end entity tb_adder;

architecture RTL of tb_adder is

    -- eu defini no adder.vhd 15 mas aqui eu posso definir outro valor
    constant data_length : integer := 20;

	signal dataa_tb : unsigned (data_length downto 0);
	signal datab_tb : unsigned (data_length downto 0);
	signal sum_tb : unsigned (data_length downto 0);

begin
    -- instancia de adder
    adder_0 : entity work.adder
        generic map(
            data_length => data_length
        )
        port map(
        -- Ideia dos fios
        -- ┌───────────────────────────┐
        -- │                           │
        -- │ dataa ─────────► dataa_tb │
        -- │ datab ─────────► datab_tb │
        -- │                           │
        -- │ sum ───────────► sum_tb   │
        -- │                           │
        -- └───────────────────────────┘

            dataa => dataa_tb,
            datab => datab_tb,
            sum   => sum_tb
        );
    

    -- """"não deixar as coisas em fase porque da problema""""
    p0 : process
        begin
            
        dataa_tb <= to_unsigned(2, dataa_tb'length);

        wait for 10 ns;

        dataa_tb <= to_unsigned(10, dataa_tb'length);

        wait for 10 ns;

        dataa_tb <= to_unsigned(200, dataa_tb'length);

        wait;
    end process;  

    p1 : process
        begin
            
        datab_tb <= to_unsigned(3, datab_tb'length);

        wait for 11 ns;

        datab_tb <= to_unsigned(20, datab_tb'length);

        wait for 11 ns;

        datab_tb <= to_unsigned(200, datab_tb'length);

        wait;

    end process;
end architecture RTL;

