-- Lucas Wollinger PLD 2026.2
-- Exercicio 3.10_a livro


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity exercise_3_10 is
    port(
        a : in std_logic;
        x : out std_logic
    );
end entity exercise_3_10;

architecture RTL of exercise_3_10 is
    -- entender melhor oque é essa atribuição aqui, a pergunta é:
    -- eu declaro aqui sinais que não são entradas e nem saídas?
    signal b : std_logic;
begin
    x <= a XOR b;
    b <= NOT a;
end architecture RTL;
