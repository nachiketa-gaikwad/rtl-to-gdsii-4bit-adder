// Testbench file
`include "full_adder.v"
module testbench;
	reg [3:0] A, B;
	reg Clock, C_in;
	wire [3:0] Sum;
	wire C_out;

	// Instantiate the module under test
	full_adder dut (.A(A), .B(B), .Clock(Clock), .C_in(C_in), .Sum(Sum), .C_out(C_out));

	// Clock generation
	always #5 Clock = ~Clock;

	// Stimulus
	initial
	begin
		$fsdbDumpvars();
		// Reset inputs
		A = 0; B = 0; C_in = 0; Clock = 0;
				
		#10; // Wait for a short time before displaying values
		$monitor ("%d ns, A = %b, B = %b, C_in = %b, C_out Sum = %b%b",  $time, A, B, C_in, C_out, Sum);
		
		// Apply test cases
		#10 A = 4'b0001; B = 4'b0001; C_in = 0; // 1 + 1 = 2 (00010)
		#20 A = 4'b0110; B = 4'b1010; C_in = 1; // 6 + 10 + 1 = 17 (10001)
		#20 A = 4'b1000; B = 4'b1111; C_in = 1; // 8 + 15 + 1 = 24 (11000)

		#20 $finish;
	end
	
endmodule
 

