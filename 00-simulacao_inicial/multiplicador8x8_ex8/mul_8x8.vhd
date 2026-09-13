-- Lucas Wollinger - PLD - IFSC 2026.2
-- Data: 08/09/2026

-- Maquina de Estados

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mul_8x8 is
    port (
        -- Entradas do bloco
        dataa          : in  unsigned(7 downto 0);
        datab          : in  unsigned(7 downto 0);
        start          : in  std_logic;
        reset_a        : in  std_logic;
        clk            : in  std_logic;
        -- Saídas do bloco
        done_flag      : out std_logic;
        product8x8_out : out unsigned(15 downto 0);
        data_seg       : out std_logic_vector(7 downto 0)
    );
end entity mul_8x8;


architecture RTL of mul_8x8 is
    -- mux4a
	signal aout : unsigned(3 downto 0);
	
    -- mux4b
    signal bout : unsigned(3 downto 0);

    -- counter
    signal count : unsigned(1 downto 0);
    signal count_aclr_n : std_logic;
    signal sel : std_logic_vector(1 downto 0);
    signal state_out : std_logic_vector(2 downto 0);
    signal clk_ena : std_logic;

    -- multi4x4
    signal product : unsigned(7 downto 0);

    -- shifter 
    signal shift_out : unsigned(15 downto 0);
    signal shift : std_logic_vector(1 downto 0);

    -- somador 
    signal sum : unsigned (15 downto 0);

    -- registrador16bits
    signal product8x8 : unsigned (15 downto 0);
    signal sclr_n : std_logic;
    
    signal product8x8_slv : std_logic_vector(15 downto 0);

    -- 7 Segmentos
    signal state_out_4_bits : std_logic_vector(3 downto 0);

begin

    mux_a : entity work.mux_when_else
        generic map(
            N => 4
        )
        port map(
            mux_in_a => dataa(3 downto 0),
            mux_in_b => dataa(7 downto 4),
            mux_sel  => sel(1),
            mux_out  => aout
        );

    mux_b : entity work.mux_when_else
        generic map(
            N => 4
        )
        port map(
            mux_in_a => datab(3 downto 0),
            mux_in_b => datab(7 downto 4),
            mux_sel  => sel(0),
            mux_out  => bout
        );
    
    -- necessário por conta do aclr_n ser para baixo, e da problema com o start, então tem que operar com uma not
    count_aclr_n <= not start;
    counter : entity work.counter
        generic map(
            N => 2
        )
        port map(
            clk       => clk,
            aclr_n    => count_aclr_n,
            count_out => count
        );
    

    mult_control : entity work.mult_control
        port map(
            clk       => clk,
            reset_a   => reset_a,
            start     => start,
            count     => count,
            input_sel => sel,
            shift_sel => shift,
            state_out => state_out,
            done => done_flag,
            clk_ena   => clk_ena,
            scrl_n    => sclr_n
        );

    shifter : entity work.shifter
        generic map(
            N => 8
        )
        port map(
            shift_input  => product,
            shift_cntrl  => shift,
            shift_output => shift_out
        );
    
    
    adder : entity work.adder
        generic map(
            data_length => 16
        )
        port map(
            dataa => shift_out,
            datab => product8x8,
            sum   => sum
        );
    
    reg16 : entity work.registrador
        port map(
            clk      => clk,
            sclr_n   => sclr_n,
            clk_ena  => clk_ena,
            data_in  => std_logic_vector(sum),
            data_out => product8x8_slv
        );

    multi4x4 : entity work.multiplier
        generic map(
            data_length => 4
        )
        port map(
            dataa   => aout,
            datab   => bout,
            product => product
        );
    
    -- não se pode fazer operações dentro do port
    state_out_4_bits <= "0" & state_out;  -- 4 bits: 0 + 3 bits de estado

    seven_segment_control_inst : entity work.seven_segment_control
        port map(
            input_segment => unsigned(state_out_4_bits),
            out_segment   => data_seg
        );

    product8x8 <= unsigned(product8x8_slv);
    product8x8_out <= product8x8;

end architecture RTL;
