// Lab 2: Multiplexed Seven-Segment Display - Mux Logic
// Thomas Lilygren
// tlilygren@g.hmc.edu
// September 9, 2025

// This module generates the modified clock and handles the multiplexer logic for the dual seven-segment display

module multiplexer(input logic reset,
				   input logic [3:0] s0, s1,
				   output logic [1:0] power,
				   output logic [3:0] out,
				   output logic switch);
	
	// Output from the mux and used to drive the HSOSC
	logic int_osc;
	
	// Establish counter to divide clock so the two segments display seemingly simultaneously without flickering
	logic [17:0] counter; 
	
	// Internal high-speed oscillator
	HSOSC #(.CLKHF_DIV(2'b01))
		hf_osc (.CLKHFPU(1'b1), .CLKHFEN(1'b1), .CLKHF(int_osc));
	
	// Counter for clock division
	always_ff @(posedge int_osc) begin
		if (reset == 0) begin
			counter <= 0;
			power[1] <= 0; // power[1] controls the power for the second display on the dual seven-segment display
			power[0] <= 1; // power[0] controls the power for the first dispaly on the dual seven-segment display
			switch <= 0; // switch acts as the enable for the mux
		end else if (counter == 18'd200000) begin
			counter <= 0; 
			power[1] <= ~power[1];
			power[0] <= ~power[0];
			switch <= ~switch;
		end else begin
			counter <= counter + 1;
		end
	end
	
	// Implement time-mux where the modified clock is the select and the output (out) is either s0 or s1
	assign out = switch ? s0:s1;
endmodule
