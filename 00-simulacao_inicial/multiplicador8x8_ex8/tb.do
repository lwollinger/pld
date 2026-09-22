# ============================================================================
# Name        : tb_mul_8x8
# Author      : Lucas Martins Wollinger
# Copyright   : Renan, Departamento de Eletrônica, Florianópolis, IFSC
# Description : Exemplo de script de compilação ModelSim para divisor de clock
# ============================================================================


#Cria biblioteca do projeto
vlib work

#compila projeto: todos os aquivo. Ordem é importante
# A ordem é importante: dependências primeiro
vcom mux.vhd
vcom counter.vhd
vcom mult_control.vhd
vcom shifter.vhd
vcom adder.vhd
vcom register.vhd
vcom multiplier.vhd
vcom seven_segment_control.vhd

# Compila o módulo principal
vcom mul_8x8.vhd

# Compila o testbench
vcom tb_mul_8x8.vhd

#Simula (work é o diretorio, tb_multiplier é o nome da entity)
vsim -voptargs="+acc" -t ns work.tb_mul_8x8

#Mosta forma de onda
view wave

#Adiciona ondas específicas
# -radix: binary, hex, dec, uns, sim 
# -label: nome da forma de onda

add wave -label clk -radix binary /clk_tb
add wave -label reset_assincrono -radix binary /reset_a_tb
add wave -label start -radix binary /start_tb
add wave -label done_flag -radix binary /done_flag_tb
# add wave -label segmentos /data_seg_tb
add wave -label output_8x8 -radix uns /product8x8_out_tb
add wave -label state /mul_8x8_inst/mult_control/state

add wave -radix binary /mul_8x8_inst/count
add wave -radix binary /mul_8x8_inst/state_out

# Simula até um 30ns
run 70ns

wave zoomfull
write wave wave.ps