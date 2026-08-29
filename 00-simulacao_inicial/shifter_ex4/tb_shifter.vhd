library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_shifter is
end entity tb_shifter;

architecture RTL of tb_shifter is
    
    constant N_tb : integer := 8;

    signal shift_input_tb: unsigned(N_tb-1 downto 0);
    signal shift_cntrl_tb: std_logic_vector(1 downto 0);
    signal shift_output_tb: unsigned(2*N_tb-1 downto 0);
    

begin


    -- Instância shifter
    shifter_inst : entity work.shifter
        generic map(
            N => N_tb
        )
        port map(
            shift_input  => shift_input_tb,
            shift_cntrl  => shift_cntrl_tb,
            shift_output => shift_output_tb
        );
    
    p0_shifter : process is
    begin
        
        shift_input_tb <= "10101100";

        -- 0000000010101100
        shift_cntrl_tb <= "00";

        wait for 10 ns;

        -- 0000101011000000
        shift_cntrl_tb <= "01";

        wait for 10 ns;

        -- 1010110000000000
        shift_cntrl_tb <= "10";

        wait for 10 ns;

        -- 0000000010101100
        shift_cntrl_tb <= "11";

        wait for 10 ns;

        wait;

    end process p0_shifter;
    

end architecture RTL;
