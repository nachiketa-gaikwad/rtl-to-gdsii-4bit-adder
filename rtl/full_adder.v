//Design file
module full_adder (A, B, C_in, C_out, Clock, Sum); 
input [3:0] A, B;
input Clock, C_in;
output reg [3:0] Sum;
output reg C_out;

reg [3:0] reg1, reg2;
reg c_in;
reg [3:0] sum_i;
reg c_out;

// Input and output registered together in one block
always @ (posedge Clock)
        begin
                // Register inputs
                reg1 <= A;
                reg2 <= B;
                c_in <= C_in;

                // Compute sum and carry
                {c_out, sum_i} = reg1 + reg2 + c_in;

                // Register the output
                Sum <= sum_i;
                C_out <= c_out;
        end 

endmodule
