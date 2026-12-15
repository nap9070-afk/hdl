onerror {resume}
radix define States {
    "7'b1000000" "0" -color "red",
    "7'b1111001" "1" -color "red",
    "7'b0100100" "2" -color "red",
    "7'b0110000" "3" -color "red",
    "7'b0011001" "4" -color "red",
    "7'b0010010" "5" -color "red",
    "7'b0000010" "6" -color "red",
    "7'b1111000" "7" -color "red",
    "7'b0000000" "8" -color "red",
    "7'b0011000" "9" -color "red",
	"7'b0001000" "A" -color "red",
	"7'b0000011" "B" -color "red",
	"7'b1000110" "C" -color "red",
	"7'b0100001" "D" -color "red",
	"7'b0000110" "E" -color "red",
	"7'b0001110" "F" -color "red",
    -default default
}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group tb /top_tb/clk
add wave -noupdate -expand -group tb /top_tb/reset
add wave -noupdate -expand -group tb /top_tb/input1
add wave -noupdate -expand -group tb /top_tb/input2
add wave -noupdate -expand -group tb /top_tb/add_btn
add wave -noupdate -expand -group tb /top_tb/uut/add_flag
add wave -noupdate -expand -group tb /top_tb/sub_btn
add wave -noupdate -expand -group tb /top_tb/uut/sub_flag
add wave -noupdate -radix States -expand -group tb /top_tb/seven_seg_a
add wave -noupdate -radix States -expand -group tb /top_tb/seven_seg_b
add wave -noupdate -radix States -expand -group tb /top_tb/seven_seg_result
add wave -noupdate -expand -group uut /top_tb/uut/flag
add wave -noupdate -expand -group uut /top_tb/uut/result
add wave -noupdate -expand -group uut /top_tb/uut/a_four_bit
add wave -noupdate -expand -group uut /top_tb/uut/b_four_bit
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 177
configure wave -valuecolwidth 40
configure wave -justifyvalue left
configure wave -signalnamewidth 1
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
WaveRestoreZoom {0 ns} {525 us}
