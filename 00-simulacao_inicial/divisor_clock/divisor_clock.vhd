-------------------------------------------------------------------
-- Name        : divisor_clock.vhd
-- Author      : Exemplo baseado em PEDRONI, Eletrônica Digital Moderna e VDHL
-- Version     : 0.1
-- Copyright   : Renan, Departamento de Eletrônica, Florianópolis, IFSC
-- Description : Exemplo de divisor de clock.
-------------------------------------------------------------------

-- bibliotecas
library ieee;
use ieee.std_logic_1164.all;

-- entidade e portas
entity divisor_clock is
    generic (
        -- Defnição de uma constante natural.
        constant MAX: natural := 5
    );    
    -- Definição das portas de entrada e saída do divisor de clock. (clk e ena são entradas, output é saída)
    port (clk, ena: in std_logic;
          output: out std_logic);
end entity;

-- arquitetura (o que o programa faz!)
-- Lembrando da estrutura de ligar entradas e saídas, é importante relembrar que,
-- signal pode ser descrita como um fio de interligação, mas ele pode ser implicito
-- ou explicio. (neste caso é implicito)
--                 ┌──────────────────────────┐
--                 │      divisor_clock       │
--                 │                          │
-- clk ────────────┼──► processo              │
--                 │       │                  │
-- ena ────────────┼──────►│                  │
--                 │       ▼                  │
--                 │     count                │
--                 │       │                  │
--                 │       ▼                  │
--                 │      temp                │
--                 │       │                  │
--                 │       │                  │
--                 │       └───────────────┐  │
--                 │                       │  │
--                 └───────────────────────┼──┘
--                                         │
--                                         ▼
--                                      output
architecture rtl of divisor_clock is
begin
    -- TUDO DENTRO DE ""PROCESS"" É SEQUENCIAL --
    p0: process(clk)
        -- Inicialmente, foi criado 2 variáveis, 
        -- uma para contar os pulsos de clock e 
        -- outra para armazenar o valor do sinal de saída.
        variable count: natural range 0 to MAX := 0;
        variable temp: std_logic := '0';
    begin
        if (rising_edge(clk)) then
            if ena = '1' then
                count := count + 1; 
                if (count = MAX) then
                    temp := not temp; -- Invertendo o valor do sinal de saída por conta da porta NOT (Invertendo o clock).
                    count := 0;
                end if;           
            end if;            
        end if;    
        output <= temp; -- Output recebe o valor do sinal de saída (temp) e alterna conforme temp muda de valor.
    end process;
end architecture;