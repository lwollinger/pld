library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ULC is
    port(
        A, B : in unsigned(7 downto 0);
        sel : in std_logic_vector(2 downto 0);
        Y : out unsigned(7 downto 0)
    );
end entity ULC;

architecture RTL of ULC is
    
begin
    process(A, B, sel)
        begin
            case sel is
                when "000" =>
                    Y <= A and B;

                when "001" =>
                    Y <= A or B;

                when "010" =>
                    Y <= A xor B;
                
                when "011" =>
                    Y <= A AND (NOT B);
                --        ┌─────┐
                --B ─────►│ NOT │──────┐
                --        └─────┘      │
                --                     ▼
                --A ─────────────────► AND ───► Y
                
                when "100" =>
                    Y <= A XOR (NOT B);

                when others =>
                    Y <= (others => '0');
            end case;
        end process;
end architecture RTL;
