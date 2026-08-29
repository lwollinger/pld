-- Lucas Wollinger - PLD - IFSC 2026.2
-- Data: 22/08/2026

-- Construa o seguinte comportamento
-- Se shift_cntrl é zero, shift_out[7:0] igual a input[7:0]
-- Se shift_cntrl é 1, shift_out[11:4] igual input[7:0] -- shift de 4-bits.
-- Se shift_cntrl é 2,  shift_out[15:8] igual input[7:0] -- shift de 8-bits
-- Se shift_cntrl is 3, shift_out[7:0] igual input[7:0]).

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity shifter is
    generic(
        constant N : integer := 8
    );
    port(
        signal shift_input: in unsigned(N-1 downto 0);
        signal shift_cntrl: in std_logic_vector(1 downto 0);
        signal shift_output: out unsigned(2*N-1 downto 0)
    );
end entity shifter;

architecture RTL of shifter is
        -- if só existe dentro de process
    begin
        process (shift_input, shift_cntrl)

            begin
            -- Como o shift_cntrl é um std_logic_vector ele pode ter vários valores além de bits.
            -- Defino isso aqui para condições como 'X' (desconhecido) entre outras que podem ocorrer.
            shift_output <= (others => '0');

            if shift_cntrl = "00" then
                shift_output(7 downto 0) <= shift_input(7 downto 0);
            elsif shift_cntrl = "01" then
                shift_output(11 downto 4) <= shift_input(7 downto 0);
            elsif shift_cntrl = "10" then
                shift_output(15 downto 8) <= shift_input(7 downto 0);
            elsif shift_cntrl = "11" then
                shift_output(7 downto 0) <= shift_input(7 downto 0);
            end if;
        end process;

end architecture RTL;
