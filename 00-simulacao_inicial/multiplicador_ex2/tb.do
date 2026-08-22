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
vcom multiplier.vhd tb_multiplier.vhd

#Simula (work é o diretorio, tb_multiplier é o nome da entity)
vsim -voptargs="+acc" -t ns work.tb_multiplier

#Mosta forma de onda
view wave

#Adiciona ondas específicas
# -radix: binary, hex, dec, uns 
# -label: nome da forma de onda

# Com labels
add wave -label dataa -radix uns  /dataa_tb
add wave -label datab -radix uns  /datab_tb
add wave -label produto   -radix uns  /product_tb

# Sem labels

#Como mostrar sinais internos do processo
# add wave -radix uns /dut_5/p0/count
# add wave -radix uns /dut_10/p0/count
# add wave -radix uns /dut_2/p0/count


#Simula até um 40ns
run 40ns

wave zoomfull
write wave wave.ps