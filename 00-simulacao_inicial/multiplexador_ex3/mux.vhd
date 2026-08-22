-- Lucas Wollinger - PLD - IFSC 2026.2
-- Data: 22/08/2026

-- Tarefa 03: multiplexador
-- Implemente os multiplexadores abaixo com as instruções "with  select" e "when else"
-- Use GENERICS para mudar o tamanho da portas de acordo com a necessidade
-- Entradas e saídas com dados devem ser declaradas como unsigned.
-- Sinais de controle devem ser std_logic(_vector).

-- O Mux funciona da seguinte forma:
-- A partir de uma seleção feita por mux_sel de 0 ou 1
-- a saida (mux_out) terá o valor de uma das entrada (mux_in_a ou mux_in_b)

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


-- =========================================================
-- MUX utilizando WITH SELECT
-- =========================================================

entity mux_with_select is
    generic(
        constant N: integer := 4      
    );

    port(
        signal mux_in_a, mux_in_b : in unsigned(N-1 downto 0);
        signal mux_sel : in std_logic_vector(0 downto 0);
        signal mux_out : out unsigned(N-1 downto 0)
    );
end entity mux_with_select;

architecture RTL of mux_with_select is

begin
    with mux_sel select
    -- Como meu mux_sel é um std_logic_vector, deve-se usar "" para comparar o valor com vetor.
        mux_out <= mux_in_a when "0",
                   mux_in_b when others;
end architecture RTL;



-- =========================================================
-- MUX utilizando WHEN ELSE
-- =========================================================

-- Porque que tem que botar isso aqui novamento pra conseguir fazer funcionar?????
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux_when_else is
    generic(
        constant N: integer := 4      
    );

    port(
        signal mux_in_a, mux_in_b : in unsigned(N-1 downto 0);
        signal mux_sel : in std_logic_vector(0 downto 0);
        signal mux_out : out unsigned(N-1 downto 0)
    );
end entity mux_when_else ;

architecture RTL of mux_when_else  is

begin
    -- Como meu mux_sel é um std_logic_vector, deve-se usar "" para comparar o valor com vetor.
    mux_out <= mux_in_a when mux_sel = "0" else
               mux_in_b;
    
end architecture RTL;
