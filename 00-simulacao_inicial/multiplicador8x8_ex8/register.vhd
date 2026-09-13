-- Lucas Wollinger - PLD - IFSC 2026.2
-- Data: 01/09/2026

-- Todas as operações ocorrem na subida de clk.
-- sclr_n é baixo, limpe a saída (prioridade mais alta).
-- Na subida do clock, verifique se clk_ena é alto.
-- clk_ena é alto, as saídas são atribuídas às entradas.
-- clk_ena é baixo, nada é feito.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity registrador is
    port(
        clk : in std_logic;
        -- Sincrono clear negativo (clear sincronizado no clock e pra zero)
        sclr_n : in std_logic;
        clk_ena : in std_logic;
        data_in : in std_logic_vector(15 downto 0);
        data_out : out std_logic_vector(15 downto 0)
    );
end entity registrador;

architecture RTL of registrador is
    
begin -- como o processo é sincrono eu posso deixar a condição de clk_ena = '0' sem atribuição.
    process (clk)
    begin
        if rising_edge(clk) then
            if(sclr_n = '0') then
                data_out <= (others  => '0');
            elsif (clk_ena = '1') then
                data_out <= data_in;
            end if;
        end if;
    end process;
    
end architecture RTL;
