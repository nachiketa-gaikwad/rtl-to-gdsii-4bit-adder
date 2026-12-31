`timescale 1ns/1ps
// Self-checking: all 2^9 input combinations, one new input per clock, 2-cycle latency.
module tb_exhaustive;
  reg [3:0] A=0,B=0; reg C_in=0, Clock=0; wire [3:0] Sum; wire C_out;
  full_adder dut(.A(A),.B(B),.C_in(C_in),.C_out(C_out),.Clock(Clock),.Sum(Sum));
  always #5 Clock=~Clock;
  reg [4:0] e1,e2; integer i, checked=0, errors=0;
  initial begin
    for (i=0;i<514;i=i+1) begin
      @(negedge Clock);
      if (i>=2) begin checked=checked+1;
        if ({C_out,Sum}!==e2) begin errors=errors+1; $display("FAIL i=%0d got %b exp %b",i-2,{C_out,Sum},e2); end end
      {C_in,B,A}=i[8:0]; e2=e1; e1=A+B+C_in;
    end
    $display("checked=%0d errors=%0d %s",checked,errors,errors?"FAIL":"PASS"); $finish;
  end
endmodule
