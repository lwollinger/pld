-- Lucas Wollinger - PLD - IFSC 2026.2
-- Data: 29/08/2026

-- Test bench do display de 7 segmentos.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_seven_segment_control is
end entity tb_seven_segment_control;

architecture RTL of tb_seven_segment_control is
    signal input_segment_tb: unsigned(3 downto 0);
    signal out_segment_tb: std_logic_vector(7 downto 0);

    
begin

    -- instância 7segments 
    seven_segment_control_inst : entity work.seven_segment_control
        port map(
            input_segment => input_segment_tb,
            out_segment   => out_segment_tb
        );
    
    p0_seven_segment : process
    begin
        input_segment_tb <= "0000";
        wait for 5 ns;
        input_segment_tb <= "0001";
        wait for 5 ns;
        input_segment_tb <= "0010";
        wait for 5 ns;
        input_segment_tb <= "0011";
        wait for 5 ns;
        input_segment_tb <= "0100";
        wait for 5 ns;
        input_segment_tb <= "0101";
        wait for 5 ns;
        input_segment_tb <= "0110";
        wait for 5 ns;
        input_segment_tb <= "0111";
        wait for 5 ns;
        input_segment_tb <= "1000";
        wait for 5 ns;
        input_segment_tb <= "1001";
        wait for 5 ns;
        input_segment_tb <= "1010";
        wait for 5 ns;
        input_segment_tb <= "1011";
        wait for 5 ns;
        input_segment_tb <= "1100";
        wait for 5 ns;
        input_segment_tb <= "1101";
        wait for 5 ns;
        input_segment_tb <= "1110";
        wait for 5 ns;
        input_segment_tb <= "1111";
        wait for 5 ns;
        wait;

    end process p0_seven_segment;
    
    

end architecture RTL;
