-- Lucas Wollinger - PLD - IFSC 2026.2
-- Data: 29/08/2026

-- IMPORTANTE
-- O bit menos significativo é o A,B,C,D.. ultimo é o .
-- O display é anodo comum

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity seven_segment_control is
    port(
        signal input_segment: in unsigned(3 downto 0);
        signal out_segment: out std_logic_vector(7 downto 0)
    );
end entity seven_segment_control;

architecture RTL of seven_segment_control is
    
begin
    process (input_segment)
    begin
        case input_segment is            --.gfedcba
            when "0000" => out_segment <= "11000000"; -- 0 
            when "0001" => out_segment <= "11111001"; -- 1 
            when "0010" => out_segment <= "10100100"; -- 2 
            when "0011" => out_segment <= "10110000"; -- 3 
            when "0100" => out_segment <= "10011001"; -- 4 
            when "0101" => out_segment <= "10010010"; -- 5 
            when "0110" => out_segment <= "10000010"; -- 6 
            when "0111" => out_segment <= "11111000"; -- 7 
            when "1000" => out_segment <= "10000000"; -- 8 
            when "1001" => out_segment <= "10010000"; -- 9 
            when "1010" => out_segment <= "10001000"; -- A 
            when "1011" => out_segment <= "10000000"; -- B 
            when "1100" => out_segment <= "11000110"; -- C 
            when "1101" => out_segment <= "11000000"; -- D 
            when "1110" => out_segment <= "10000110"; -- E 
            when "1111" => out_segment <= "10001110"; -- F
            when others => out_segment <= "00000000"; -- ERRO
        end case;
    end process;
end architecture RTL;
