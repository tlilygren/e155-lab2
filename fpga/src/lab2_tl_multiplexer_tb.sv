// E155 Lab 2: Multiplexed Seven-Segment Display - Multiplexer Testbench
// Thomas Lilygren
// tlilygren@g.hmc.edu
// September 9, 2025

// This module serves to test the multiplexer logic that controls the hex values displayed on the seven-segment displays
`timescale 1ns/1ns

module mux_testbench();
	logic clk;
	logic reset;
	logic [3:0] s0;
	logic [3:0] s1;
	logic [3:0] out;
	logic [1:0] power;
	logic [17:0] counter;
	logic [31:0] errors;
	logic select_expected;
	
	// Instantiate DUT - multiplexer module
	multiplexer dut(reset, s0, s1, power, out, switch);
	
// Generate clock with the same frequency as the modified oscillator
assign clk = switch;

// Modify the expected multiplexer select value at each rising edge of the clock
always_ff @(posedge clk) begin
	if(!reset) begin
		select_expected <= 1;
	end else begin
		select_expected <= ~select_expected;
	end
end

// In the initial block, implement a nested for loop to check all permutations of the two input switches
initial begin
	// Initialize starting switch states
	s0 = 4'b0000; s1=4'b0000; reset=0; #22; reset=1;
	for (int i=0; i<16; i++)begin
		for (int j=0; j<16; j++)begin
			// At the positive edge of the clock, update the switches to the iterations specified in the for loop nest
			@(posedge clk);
			s0 = i;
			s1 = j;
			// At the negative edge of the clock, confirm that the multiplexer output receives the value from the desired switch
			@(negedge clk);
			assert(out == select_expected ? s0:s1);
		end
	end
end

	

endmodule