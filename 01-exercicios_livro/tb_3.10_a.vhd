-- Lucas Wollinger PLD 2026.2
-- Exercicio 3.10_a livro


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_3 is
end entity tb_3;

architecture RTL of tb_3 is
    signal a_tb : std_logic;
    signal x_tb : std_logic;
    signal b_tb : std_logic;

begin

    exercise_3_10_instance : entity work.exercise_3_10
        port map(
            a => a_tb,
            x => x_tb
        );

    
    p0_exercise_3_10 : process is
    begin

        a_tb <= '0';

        wait for 10 ns;

        a_tb <= '1';
        
        wait for 10 ns;

        wait;

    end process p0_exercise_3_10;


end architecture RTL;
