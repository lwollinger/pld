-- Lucas Wollinger
-- P1 - ULA 
-- 17/09/2026


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ULA is
    generic(
        constant N: integer := 8
    );
    port(
        A, B : in unsigned(N-1 downto 0);
        sel : in std_logic_vector(2 downto 0);
        clk : in std_logic;
        rst_n : in std_logic;
        resultado : out unsigned(N-1 downto 0);
        zero : out std_logic;
        overflow : out std_logic
    );
end entity ULA;

architecture RTL of ULA is
    
begin
    process (clk)
        variable Y : unsigned(N downto 0);
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                Y := (others => '0');
                resultado <= (others => '0');
                zero <= '0';
                overflow <= '0';
            else
                case sel is
                    when "000" => Y := ('0' & A) + ('0' & B);
                    when "001" => Y := ('0' & A) - ('0' & B);
                    when "010" => Y := ('0' & A) AND ('0' & B);
                    when "011" => Y := ('0' & A) OR ('0' & B);
                    when "100" => Y := ('0' & A) XOR ('0' & B);
                    when others =>
                        Y := (others => '0');
                end case;
                if Y = to_unsigned(0, N-1) then
                    zero <= '1'; 
                else 
                    zero <= '0'; 
                end if;
                if Y(N) = '1' then
                    overflow <= '1';
                else
                    overflow <= '0';
                end if;
                
            end if;
            resultado <= Y(N-1 downto 0);
        end if;
    end process;
    

end architecture RTL;
