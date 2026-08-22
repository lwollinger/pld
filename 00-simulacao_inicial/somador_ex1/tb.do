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
vcom adder.vhd tb_adder.vhd

#Simula (work é o diretorio, tb_adder é o nome da entity)
vsim -voptargs="+acc" -t ns work.tb_adder

#Mosta forma de onda
view wave

#Adiciona ondas específicas
# -radix: binary, hex, dec
# -label: nome da forma de onda

# Com labels
add wave -label dataa -radix dec  /dataa_tb
add wave -label datab -radix dec  /datab_tb
add wave -label sum   -radix dec  /sum_tb

# Sem labels


#Como mostrar sinais internos do processo
# add wave -radix dec /dut_5/p0/count
# add wave -radix dec /dut_10/p0/count
# add wave -radix dec /dut_2/p0/count


#Simula até um 40ns
run 40ns

wave zoomfull
write wave wave.ps