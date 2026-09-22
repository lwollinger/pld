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
vcom ULA.vhd tb_ULA.vhd

#Simula (work é o diretorio, tb_multiplier é o nome da entity)
vsim -voptargs="+acc" -t ns work.tb_ULA

#Mosta forma de onda
view wave

#Adiciona ondas específicas
# -radix: binary, hex, dec, uns 
# -label: nome da forma de onda

# Com labels
add wave -label clk -radix binary  /clk_tb
add wave -label rst_n -radix binary  /rst_n_tb
add wave -label A -radix uns  /A_tb
add wave -label B -radix uns  /B_tb
add wave -label Sel -radix uns  /sel_tb
add wave -label resultado  -radix uns  /resultado_tb
add wave -label zero -radix binary   /zero_tb
add wave -label overflow  -radix binary  /overflow_tb

# Sem labels

#Como mostrar sinais internos do processo
# add wave -radix uns /dut_5/p0/count
# add wave -radix uns /dut_10/p0/count
# add wave -radix uns /dut_2/p0/count


#Simula até um 40ns
run 70ns

wave zoomfull
write wave wave.ps