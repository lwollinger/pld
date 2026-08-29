library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tipos_atribuicoes is
    port (
    r, t, g, h : in std_logic;
    qb : out std_logic
    );
end entity tipos_atribuicoes;

architecture RTL of tipos_atribuicoes is
    signal qa : std_logic;
begin
    qa <= r or t;
    qb <= qa and not (g xor h);
end architecture RTL;

