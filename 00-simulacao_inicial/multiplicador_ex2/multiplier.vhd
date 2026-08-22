-- Lucas Wollinger - PLD - IFSC 2026.2
-- Data: 20/08/2026

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity multiplier is
    generic(
        -- valores padrões
        constant data_length: integer := 4
    );

    port(
        signal dataa, datab: in unsigned (data_length-1 downto 0);
        signal product: out unsigned (2*data_length-1 downto 0)
    );
end entity multiplier;

architecture RTL of multiplier is
    
begin
    product <= dataa * datab;
end architecture RTL;
