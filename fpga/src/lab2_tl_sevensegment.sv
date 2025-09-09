// Lab 2: Multiplexed Seven-Segment Display - Seven-Segment Control
// Thomas Lilygren
// tlilygren@g.hmc.edu
// September 9, 2025

// This module controls the combinational logic for both seven-segment displays
// Each seven-segment display will show a hex value based on the binary positions of a 4-input DIP switch

module sevensegment(input logic [3:0] s,
					output logic [6:0] seg);
	// s oriented in the order: s[3],s[2],s[1],s[0]
	// seg oriented in the order: seg[6],seg[5], seg[4], seg[3], seg[2], seg[1], seg[0]
	// The seg orientation corresponds to segments g,f,e,d,c,b,a in that order
	// Elements are active low; 0:on and 1:off
	always_comb
		case(s)
			4'b1111: seg = 7'b1000000; // Produces 0; all segments on except G
			4'b1110: seg = 7'b1111001; // Produces 1; only segments B and C on
			4'b1101: seg = 7'b0100100; // Produces 2; all segments on except F and C 
			4'b1100: seg = 7'b0110000; // Produces 3; all segments on except F and E
			4'b1011: seg = 7'b0011001; // Produces 4; all segments on except A, E, and D
			4'b1010: seg = 7'b0010010; // Produces 5; all segments on except B and E
			4'b1001: seg = 7'b0000010; // Produces 6; all segments on except B
			4'b1000: seg = 7'b1111000; // Produces 7; only segments A, B, and C on
			4'b0111: seg = 7'b0000000; // Produces 8; all segments on
			4'b0110: seg = 7'b0011000; // Produces 9; all segments on except E and D
			4'b0101: seg = 7'b0001000; // Produces A; all segments on except D
			4'b0100: seg = 7'b0000011; // Produces b; all segments on except A and B
			4'b0011: seg = 7'b1000110; // Produces C; all segments on except B, C, and G
			4'b0010: seg = 7'b0100001; // Produces d; all segments on except A and F
			4'b0001: seg = 7'b0000110; // Produces E; all segments on except B and C
			4'b0000: seg = 7'b0001110; // Produces F; all segments on except B, C, and D
			default: seg = 7'b1111111; // All off
		endcase
endmodule
