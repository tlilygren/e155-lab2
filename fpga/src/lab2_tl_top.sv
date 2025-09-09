// Lab 2: Multiplexed Seven-Segment Display Top Module
// Thomas Lilygren
// tlilygren@g.hmc.edu
// September 9, 2025

// This module controls two independent seven-segment displays, each capable of displaying the 16 hex digits
// The module employs a time-multiplexer, sums the two hex digits, and outputs the sum in binary via external LEDs

module top(input logic reset,
		   input logic [3:0] s0, s1,
		   output logic [4:0] led,
		   output logic [1:0] power,
		   output logic [6:0] seg);
	logic [3:0] out;
	logic switch;
	
	// Call multiplexer module
	multiplexer mux(reset, s0, s1, power, out, switch);
	
	// Call 7-segment display module with input s and output seg
	sevensegment display(out, seg); 
	
	// Call LED display module with inputs s0 and s1 and output led
	leds sum(s0, s1, led);
endmodule
