// Lab 2: Multiplexed Seven-Segment Design - LED Display Testbench
// Thomas Lilygren
// tlilygren@g.hmc.edu
// September 9, 2025

// This module serves to test the external 5-LED Display that represents the binary sum of the two hex digits

`timescale 1ns/1ns

module leds_testbench();
	logic clk;
	logic reset;
	logic [3:0] s0, s1;
	logic [4:0] led;

// Instantiate device under test (DUT).
leds dut(s0, s1, led);

// Generate clock
always begin 
	clk=1'b1; #5; clk=1'b0; #5; 
end

// To test each unique combination of the two inputs with test vectors would be very time-consuming and error prone
// To test each combination, use a series of if/else statements

// Declare initial states
initial 
	begin
		s0=4'b0000; s1=4'b0000; reset=0; #22; reset=1;
	end

// Validate output on the rising edge of the clock
// Recall that s0 and s1 are powered low, so we must negate each to get the proper led output
always @(posedge clk) begin
	assert (led == ~s0 + ~s1);
end

// Check results on falling edge of clk and increment switch values.
always @(negedge clk)
	if (reset) begin
		// Test all possible s1 combinations with s0 at 4'b1111; stop the test after this point
		if (s0 == 4'b1111) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				$stop;
			end
		end 
		// Test all s1 at next s0 value, continue this pattern until the top condition involves s0 == 4'b0000
		else if (s0 == 4'b1110) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end
		else if (s0 == 4'b1101) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end			
		else if (s0 == 4'b1100) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end			
		else if (s0 == 4'b1011) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end		
		else if (s0 == 4'b1010) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end			
		else if (s0 == 4'b1001) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end		
		else if (s0 == 4'b1000) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end		
		else if (s0 == 4'b0111) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end		
		else if (s0 == 4'b0110) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end		
		else if (s0 == 4'b0101) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end			
		else if (s0 == 4'b0100) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end			
		else if (s0 == 4'b0011) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end		
		else if (s0 == 4'b0010) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end		
		else if (s0 == 4'b0001) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end		
		else if (s0 == 4'b0000) begin
			if(s1 < 4'b1111) begin
				s1 <= s1+1'b1;
			end else begin
				s0 <= s0 + 1'b1;
				s1 <= 0;
			end
		end		
		else begin
			$display("All done");
		end
end
endmodule
