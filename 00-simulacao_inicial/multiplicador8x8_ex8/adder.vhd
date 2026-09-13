-- adder.vhd é a classe de soma

-- Objetivo é criar um somador de 4 bits
-- Lucas Wollinger - PLD - IFSC 2026.2

-- Somador 4 bits
-- usar generics para mudar o tamanho da porta de acordo com a necessidade
-- Entradas e saídas devem ser declaras como usigned
-- Usar apenas pacotes ieee_numeric_standard.all  para operações aritiméticas


-- entidade e portas
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity adder is 
    -- Definição das portas de entrada e saída do divisor do adder.
    generic (
        -- Generic sempre é constante (valor padrão definido, precisa ser definido
        -- mas não necessáriamente vou usar, ele vai ser padrão só se eu não definir)
        constant data_length: integer := 16
    );  
    port (
        -- Porta sempre é sinal
        signal dataa, datab: in unsigned (data_length-1 downto 0);
        signal sum: out unsigned (data_length-1 downto 0)
    );
end entity adder;

architecture RTL of adder is
    
begin
    sum <= dataa + datab;
end architecture RTL;
