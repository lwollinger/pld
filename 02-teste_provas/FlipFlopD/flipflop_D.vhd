-- Exercício: Implemente em VHDL um flip-flop D de 8 bits 
-- com clk, rst_n, entrada D e saída Q. O reset deve ser 
-- assíncrono e ativo em nível baixo. Quando rst_n = '0', 
-- Q deve assumir "00000000". Caso contrário, na borda de 
-- subida de clk, Q deve receber D.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity flipflop_D is
    generic (
        constant N : integer := 8
    );
    port(
        signal D : in unsigned(N-1 downto 0);
        signal clk : in std_logic;
        signal arst_n : in std_logic;
        signal Q : out unsigned(N-1 downto 0)
    );
end entity flipflop_D;

architecture RTL of flipflop_D is
    
begin
    process (clk, arst_n)
    begin
        if arst_n = '0' then
            Q <= (others => '0');
        elsif rising_edge(clk) then
            Q <= D;
        end if;
    end process;
end architecture RTL;
