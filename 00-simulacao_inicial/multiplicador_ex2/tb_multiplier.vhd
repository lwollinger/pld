library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_multiplier is
end entity tb_multiplier;

architecture RTL of tb_multiplier is

    constant data_length_tb: integer := 4;

    signal dataa_tb, datab_tb:  unsigned (data_length_tb-1 downto 0);
    signal product_tb: unsigned (2*data_length_tb-1 downto 0);

    begin

    multiplier_instance : entity work.multiplier
        generic map(
            data_length  => data_length_tb
        )
        port map(
            dataa   => dataa_tb,
            datab   => datab_tb,
            product => product_tb
        );

    multiplier_p0 : process is
    begin
        dataa_tb <= to_unsigned(2, dataa_tb'length);

        wait for 10 ns;

        dataa_tb <= to_unsigned(3, dataa_tb'length);

        wait for 10 ns;

        dataa_tb <= to_unsigned(4, dataa_tb'length);

        wait for 11 ns;
    end process multiplier_p0;

    multiplier_p1 : process is
    begin
        datab_tb <= to_unsigned(5, datab_tb'length);

        wait for 11 ns;

        datab_tb <= to_unsigned(6, datab_tb'length);

        wait for 11 ns;

        datab_tb <= to_unsigned(7, datab_tb'length);

        wait for 11 ns;
    end process multiplier_p1;
    
end architecture RTL;
