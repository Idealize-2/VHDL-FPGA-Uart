onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix unsigned /tbrxserial/TM
add wave -noupdate /tbrxserial/RstB
add wave -noupdate /tbrxserial/SerDataIn
add wave -noupdate /tbrxserial/RxFfFull
add wave -noupdate -radix hexadecimal /tbrxserial/RxFfWrData
add wave -noupdate /tbrxserial/RxFfWrEn
add wave -noupdate /tbrxserial/u_RxSerial/rState
add wave -noupdate /tbrxserial/u_RxSerial/rSerDataIn
add wave -noupdate /tbrxserial/u_RxSerial/rRxFfWrEn
add wave -noupdate -radix unsigned /tbrxserial/u_RxSerial/dataCnt
add wave -noupdate /tbrxserial/u_RxSerial/storeData
add wave -noupdate /tbrxserial/u_RxSerial/rRxFfFull
add wave -noupdate /tbrxserial/u_RxSerial/rRxFfWrEn
add wave -noupdate /tbrxserial/u_RxSerial/rBaudEnd
add wave -noupdate -radix unsigned /tbrxserial/u_RxSerial/rBaudCnt
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {263899200 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 221
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {659900 ps} {277819 ns}
