// Lab 2: Multiplexed Seven-Segment Design - LED Control
// Thomas Lilygren
// tlilygren@g.hmc.edu
// September 9, 2025

// This module controls the 5 external LEDs on the breadboard.
// This LED display shows the sum of the two hex digits on the seven-segment displays in binary
// The uppermost LED on the board is the most significant bit and the lowest is the LSB
// Recall the switches are powered low, so we negate their values to get the proper LED output

module leds(input logic [3:0] s0, s1,
			output logic [4:0] led);
	assign led = ~s0 + ~s1;
endmodule
