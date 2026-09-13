-- Lucas Wollinger - PLD - IFSC 2026.2
-- Data: 13/09/2026

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mult_control is
    port(
        clk : in std_logic;
        reset_a : in std_logic;
        start : in std_logic;
        count : in unsigned(1 downto 0);
        input_sel : out std_logic_vector(1 downto 0);
        shift_sel : out std_logic_vector(1 downto 0);
        state_out : out std_logic_vector(2 downto 0);
        done : out std_logic;
        clk_ena : out std_logic;
        scrl_n : out std_logic
    );
end entity mult_control;

architecture RTL of mult_control is

    -- Criando o enum
    type state_type is (IDLE, LSB, MID, MSB, CALC_DONE, ERR);
    signal state : state_type;
    
begin
    -- Criação da maquina de estados

    -- 1 - etapa de transição de estados.
    process (clk, reset_a)
    begin
        if reset_a ='1' then
            state <= IDLE;
        elsif rising_edge(clk) then
            case state is
                when IDLE =>
                    if start = '1' then
                        state  <= LSB;
                    end if;
                when LSB =>
                    if start = '0' and count = "00" then
                        state  <= MID;
                    else
                        state  <= ERR;
                    end if;
                when MID =>
                    if start = '0' and count = "10" then
                        state  <= MSB;
                    elsif start = '0' and count = "01" then
                        -- Permanece em MID
                    else
                        state  <= ERR;
                    end if;
                when MSB =>
                    if start = '0' and count = "11" then
                        state  <= CALC_DONE;
                    else
                        state  <= ERR;
                    end if;
                when CALC_DONE =>
                    if start = '0' then
                        state  <= IDLE;
                    elsif start = '1' then
                        state  <= ERR;
                    end if;
                when ERR => -- esse não precisa colocar autodirecionamento
                    if start = '1' then
                        state  <= LSB;
                    end if;
            end case;
        end if;
    end process;
    

    	
	-- 2 - Saídas tipo Moore:
	-- Apenas relacionadas com o estado.
    process(state)
    begin
        case state is
            when IDLE =>
                state_out <= "000";
            when LSB =>
                state_out <= "001";
            when MID =>
                state_out <= "010";
            when MSB =>
                state_out <= "011";
            when CALC_DONE =>
                state_out <= "100";
            when ERR =>
                state_out <= "101";
        end case;
    end process;


   	-- 3 - Saídas tipo Mealy:
	-- Relacionadas com o transições de estado e com entradas.
    process(state, start, count)
    begin
        -- Valores iniciais padrão
        input_sel <= "00";
        shift_sel <= "00";
        done      <= '0';
        clk_ena   <= '0';
        scrl_n    <= '1';

        case State is
            when IDLE =>
                -- saídas mealy de IDLE
                -- if start = 0, ainda continua com saídas iniciais.
                if start = '1' then
                    -- IDLE -> LSB
                    clk_ena   <= '1';
                    scrl_n    <= '0';
                end if;
            when LSB =>
                -- saídas de LSB
                if start = '0' and count = "00" then
                    -- LSB -> MID
                    input_sel <= "00";
                    shift_sel <= "00";
                    done      <= '0';
                    clk_ena   <= '1';
                    scrl_n    <= '1';
                end if;
            when MID =>
                -- saídas de MID
                if start = '0' and count = "01" then
                    --  MID -> MID
                    input_sel <= "01";
                    shift_sel <= "01";
                    done      <= '0';
                    clk_ena   <= '1';
                    scrl_n    <= '1';
                elsif start = '0' and count = "10" then
                    -- MID -> MSB
                    input_sel <= "10";
                    shift_sel <= "01";
                    done      <= '0';
                    clk_ena   <= '1';
                    scrl_n    <= '1';       
                end if;
            when MSB =>
                -- saídas de MSB
                if start = '0' and count = "11" then
                    -- MSB -> CALC_DONE
                    input_sel <=  "11";
                    shift_sel <=  "10";
                    done <=  '0';
                    clk_ena <= '1';
                    scrl_n <= '1';                  
                end if;
            when CALC_DONE =>
                -- saídas de CALC_DONE
                if start = '0' then
                    -- CALC_DONE -> IDLE
                    done <=  '1';
                    clk_ena <= '0';
                    scrl_n <= '1';
                elsif start = '1' then
                    -- CALC_DONE -> ERR
                    done <=  '0';
                    clk_ena <= '0';
                    scrl_n <= '1';
                end if;
            when ERR =>
                -- saídas de ERR
                -- ERR -> LSB
                if start = '1' then
                    -- ERR -> IDLE
                    done <=  '0';
                    clk_ena <= '1';
                    scrl_n <= '0';
                elsif start = '0' then
                    -- ERR -> ERR
                    done <=  '0';
                    clk_ena <= '0';
                    scrl_n <= '1';
                end if;
        end case;
    end process;
        
    
end architecture RTL;
