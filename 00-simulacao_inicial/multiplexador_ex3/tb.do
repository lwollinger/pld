# ============================================================================
# Name        : tb_divisor.do
# Author      : Renan Augusto Starke
# Version     : 0.1
# Copyright   : Renan, Departamento de Eletrônica, Florianópolis, IFSC
# Description : Exemplo de script de compilação ModelSim para divisor de clock
# ============================================================================


#Cria biblioteca do projeto
vlib work

#compila projeto: todos os aquivo. Ordem é importante
vcom mux.vhd mux_tb.vhd

#Simula (work é o diretorio, tb_multiplier é o nome da entity)
vsim -voptargs="+acc" -t ns work.mux_tb

#Mosta forma de onda
view wave

#Adiciona ondas específicas
# -radix: binary, hex, dec, uns 
# -label: nome da forma de onda

# Com labels
add wave -label mux_in_a -radix uns  /mux_in_a_tb
add wave -label mux_in_b -radix uns  /mux_in_b_tb
add wave -label mux_sel /mux_sel_tb
add wave -label mux_out -radix uns  /mux_out_with_select_tb
add wave -label mux_out -radix uns  /mux_out_when_else_tb

# Sem labels

#Como mostrar sinais internos do processo
# add wave -radix uns /dut_5/p0/count
# add wave -radix uns /dut_10/p0/count
# add wave -radix uns /dut_2/p0/count


# Simula até um 30ns
run 30ns

wave zoomfull
write wave wave.ps