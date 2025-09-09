// E155 Lab 1: FPGA and MCU Setup and Testing - Top Testbench
// Thomas Lilygren
// tlilygren@g.hmc.edu
// September 2, 2025

// This module confirms the logic for the top module to ensure proper 7-Segment Display logic before implementation
`timescale 1ns/1ns

module sevensegment_testbench();
	logic clk;
	logic reset;
	logic [3:0] s;
	logic [6:0] seg;
	logic [6:0] segexpected;
		// These variables or signals represent 1 input, 1 output, 1 expected output
	logic [31:0] vectornum, errors;
		// vectornum shows the number of test vectors that has been applied.
		// errors represents the number of errors found.
	logic [10:0] testvectors[10000:0];
		// Above is an 11-bit binary array named testvectors with index 0 to 10000
	
	// 16 test vectors for this module in the following order
	// s3,s2,s1,s0_seg6,seg5,seg4,seg3,seg2,seg1,seg0
	// Elements are powered low, so 0 indicates on and 1 indicates off
	assign testvectors[0] = 11'b1111_1000000; // 0
	assign testvectors[1] = 11'b1110_1111001; // 1
	assign testvectors[2] = 11'b1101_0100100; // 2
	assign testvectors[3] = 11'b1100_0110000; // 3
	assign testvectors[4] = 11'b1011_0011001; // 4
	assign testvectors[5] = 11'b1010_0010010; // 5
	assign testvectors[6] = 11'b1001_0000010; // 6
	assign testvectors[7] = 11'b1000_1111000; // 7
	assign testvectors[8] = 11'b0111_0000000; // 8
	assign testvectors[9] = 11'b0110_0011000; // 9
	assign testvectors[10] = 11'b0101_0001000; // A
	assign testvectors[11] = 11'b0100_0000011; // b
	assign testvectors[12] = 11'b0011_1000110; // C
	assign testvectors[13] = 11'b0010_0100001; // d
	assign testvectors[14] = 11'b0001_0000110; // E
	assign testvectors[15] = 11'b0000_0001110; // F

// Instantiate device under test (DUT).
sevensegment dut(s, seg);

// Generate clock
always begin 
	clk=1'b1; #5; clk=1'b0; #5; 
end

// Start of test.
initial
	begin
		vectornum=0; errors=0; reset=0; #22; reset=1;
	end
	
// Apply test vectors on rising edge of clk.
always @(posedge clk)
	begin
		#1;
		// Break the current 11-bit test vector into 1 input and 1 expected output
		{s, segexpected} = testvectors[vectornum];
	end
	
// Check results on falling edge of clk.
always @(negedge clk)
	if (reset) begin
		// Detect error by checking if outputs from DUT match expectation
		if (seg !== segexpected) begin
			// If error is detected, print the 1 input, 1 output, 1 expected output
			$display("Error: inputs = %b", {s});
			$display(" outputs = %b (%b expected)", seg, segexpected);
			errors = errors + 1;
		end
		vectornum = vectornum + 1;
		
		// Test is complete when all vectors tested and stop
		if (testvectors[vectornum] === 11'bx) begin
			$display("%d tests completed with %d errors", vectornum, errors);
			$stop;
		end
end
endmodule