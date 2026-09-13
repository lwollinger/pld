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
vcom register.vhd tb_register.vhd

#Simula (work é o diretorio, tb_multiplier é o nome da entity)
vsim -voptargs="+acc" -t ns work.tb_register

#Mosta forma de onda
view wave

#Adiciona ondas específicas
# -radix: binary, hex, dec, uns, sim 
# -label: nome da forma de onda

# Com labels
add wave -label clk -radix binary  /clk_tb
add wave -label clear_not -radix binary  /sclr_n_tb
add wave -label clock_enable -radix binary  /clk_ena_tb
add wave -label input -radix binary /data_in_tb
add wave -label output -radix binary /data_out_tb

# Sem labels

#Como mostrar sinais internos do processo
# add wave -radix uns /dut_5/p0/count
# add wave -radix uns /dut_10/p0/count
# add wave -radix uns /dut_2/p0/count


# Simula até um 30ns
run 70ns

wave zoomfull
write wave wave.ps