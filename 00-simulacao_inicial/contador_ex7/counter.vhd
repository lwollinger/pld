-- Lucas Wollinger - PLD - IFSC 2026.2
-- Data: 07/09/2026

-- A saída vai para ``00'' imediatamente quando aclr_n é baixo.
-- Se aclr_n não é baixo, o contador é incrementado em 1 na subida do clock.
-- Use uma variável.
-- aclr_n tem prioridade sobre a verificação da subida do clk.
-- Use  pacotes STD_LOGIC_1164 e NUMERIC_STD.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter is
    generic (
        N : integer := 2
    );
    port(
        clk : in std_logic;
        aclr_n : in std_logic; -- Assincrono clear not
        count_out : out unsigned(N-1 downto 0)
    );
end entity counter;

architecture RTL of counter is
    
begin
    process (clk, aclr_n)
        variable count : unsigned(N-1 downto 0);
    begin
        if aclr_n = '0' then
            count := (others => '0');
        elsif rising_edge(clk) then
            count := count + 1;
        end if;
        count_out  <= count;
    end process;
end architecture RTL;
