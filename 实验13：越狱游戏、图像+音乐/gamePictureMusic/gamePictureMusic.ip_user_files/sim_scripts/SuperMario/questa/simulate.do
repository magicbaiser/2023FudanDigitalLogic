onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib SuperMario_opt

do {wave.do}

view wave
view structure
view signals

do {SuperMario.udo}

run -all

quit -force
