vlib work
vlog Traffic_Light_controller.v Clock_Divider.v tb_Traffic.v

vsim -voptargs=+acc work.tb_traffic

add wave *
add wave -position insertpoint \
sim:/tb_traffic/DUT/cs \
sim:/tb_traffic/DUT/ns

add wave -position insertpoint \
sim:/tb_traffic/DUT/timer_cnt

add wave -position insertpoint \
sim:/tb_traffic/DUT/one_second

run -all
#quit -sim