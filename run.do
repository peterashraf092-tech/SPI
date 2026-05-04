quit -sim
vdel -all -lib work

vlib work
vmap work work

vlog -sv SPI_TOP_MODULE.v
vlog -sv "SPI_SLAVE (2).v"
vlog -sv spi_ram.v
vlog -sv spi_tb.v

vsim -voptargs=+acc work.spi_tb

view wave
delete wave *

add wave sim:/spi_tb/*

run -all
wave zoom full

alias rr {restart -f; run -all}
alias rw {restart -f}
