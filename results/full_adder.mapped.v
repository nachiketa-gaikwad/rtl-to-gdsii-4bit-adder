/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : V-2023.12-SP5
// Date      : Sat Oct 24 15:48:04 2026
/////////////////////////////////////////////////////////////


module full_adder ( A, B, C_in, C_out, Clock, Sum );
  input [3:0] A;
  input [3:0] B;
  output [3:0] Sum;
  input C_in, Clock;
  output C_out;
  wire   N5, N6, N7, N8, N9, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40,
         n41, n50, n51, n52;
  wire   [3:0] reg1;
  wire   [3:0] reg2;

  DFFX1_RVT \Sum_reg[1]  ( .D(N6), .CLK(Clock), .Q(Sum[1]) );
  DFFX1_RVT \Sum_reg[0]  ( .D(N5), .CLK(Clock), .Q(Sum[0]) );
  DFFX1_RVT \Sum_reg[2]  ( .D(N7), .CLK(Clock), .Q(Sum[2]) );
  DFFX1_RVT C_out_reg ( .D(N9), .CLK(Clock), .Q(C_out) );
  DFFX1_RVT \Sum_reg[3]  ( .D(N8), .CLK(Clock), .Q(Sum[3]) );
  DFFX1_RVT \reg2_reg[3]  ( .D(n15), .CLK(Clock), .Q(reg2[3]) );
  DFFX1_RVT \reg2_reg[2]  ( .D(n13), .CLK(Clock), .Q(reg2[2]) );
  DFFX1_RVT \reg2_reg[1]  ( .D(n5), .CLK(Clock), .Q(reg2[1]) );
  DFFX1_RVT \reg1_reg[3]  ( .D(n19), .CLK(Clock), .Q(reg1[3]) );
  DFFX1_RVT \reg1_reg[2]  ( .D(n9), .CLK(Clock), .Q(reg1[2]) );
  DFFX1_RVT \reg1_reg[1]  ( .D(n7), .CLK(Clock), .Q(reg1[1]) );
  DFFX1_RVT \reg1_reg[0]  ( .D(n17), .CLK(Clock), .Q(reg1[0]), .QN(n50) );
  DFFX1_RVT \reg2_reg[0]  ( .D(n11), .CLK(Clock), .QN(n52) );
  DFFX1_RVT c_in_reg ( .D(n3), .CLK(Clock), .QN(n51) );
  NOR2X2_RVT U3 ( .A1(reg1[1]), .A2(reg2[1]), .Y(n37) );
  NOR2X2_RVT U4 ( .A1(reg1[2]), .A2(reg2[2]), .Y(n32) );
  INVX1_RVT U5 ( .A(n29), .Y(n25) );
  XOR2X1_RVT U6 ( .A1(n41), .A2(n40), .Y(N6) );
  XNOR2X1_RVT U7 ( .A1(n36), .A2(n35), .Y(N7) );
  INVX0_RVT U8 ( .A(n1), .Y(n22) );
  OAI21X1_RVT U9 ( .A1(n37), .A2(n41), .A3(n38), .Y(n36) );
  OA21X1_RVT U10 ( .A1(n50), .A2(n31), .A3(n30), .Y(n41) );
  NOR2X0_RVT U11 ( .A1(reg1[3]), .A2(reg2[3]), .Y(n29) );
  OR2X1_RVT U12 ( .A1(n52), .A2(n51), .Y(n30) );
  OA21X1_RVT U13 ( .A1(n38), .A2(n32), .A3(n33), .Y(n1) );
  INVX1_RVT U14 ( .A(n16), .Y(n17) );
  INVX1_RVT U15 ( .A(n14), .Y(n15) );
  INVX1_RVT U16 ( .A(n12), .Y(n13) );
  INVX1_RVT U17 ( .A(n18), .Y(n19) );
  INVX1_RVT U18 ( .A(n10), .Y(n11) );
  INVX1_RVT U19 ( .A(n4), .Y(n5) );
  INVX1_RVT U20 ( .A(n6), .Y(n7) );
  INVX1_RVT U21 ( .A(n2), .Y(n3) );
  INVX1_RVT U22 ( .A(n8), .Y(n9) );
  INVX4_RVT U23 ( .A(C_in), .Y(n2) );
  INVX4_RVT U24 ( .A(B[1]), .Y(n4) );
  INVX4_RVT U25 ( .A(A[1]), .Y(n6) );
  INVX4_RVT U26 ( .A(A[2]), .Y(n8) );
  INVX4_RVT U27 ( .A(B[0]), .Y(n10) );
  INVX4_RVT U28 ( .A(B[2]), .Y(n12) );
  INVX4_RVT U29 ( .A(B[3]), .Y(n14) );
  INVX4_RVT U30 ( .A(A[0]), .Y(n16) );
  INVX4_RVT U31 ( .A(A[3]), .Y(n18) );
  NOR2X0_RVT U32 ( .A1(n32), .A2(n37), .Y(n23) );
  AOI21X1_RVT U33 ( .A1(n24), .A2(n23), .A3(n22), .Y(n28) );
  AND2X1_RVT U34 ( .A1(n52), .A2(n51), .Y(n31) );
  INVX0_RVT U35 ( .A(n31), .Y(n20) );
  NAND2X0_RVT U36 ( .A1(n20), .A2(n30), .Y(n21) );
  XNOR2X1_RVT U37 ( .A1(n21), .A2(reg1[0]), .Y(N5) );
  OAI21X1_RVT U38 ( .A1(n50), .A2(n31), .A3(n30), .Y(n24) );
  NAND2X0_RVT U39 ( .A1(reg1[1]), .A2(reg2[1]), .Y(n38) );
  NAND2X0_RVT U40 ( .A1(reg1[2]), .A2(reg2[2]), .Y(n33) );
  NAND2X0_RVT U41 ( .A1(reg1[3]), .A2(reg2[3]), .Y(n27) );
  AND2X1_RVT U42 ( .A1(n25), .A2(n27), .Y(n26) );
  XNOR2X2_RVT U43 ( .A1(n28), .A2(n26), .Y(N8) );
  OAI21X2_RVT U44 ( .A1(n29), .A2(n28), .A3(n27), .Y(N9) );
  INVX0_RVT U45 ( .A(n32), .Y(n34) );
  NAND2X0_RVT U46 ( .A1(n34), .A2(n33), .Y(n35) );
  INVX0_RVT U47 ( .A(n37), .Y(n39) );
  NAND2X0_RVT U48 ( .A1(n39), .A2(n38), .Y(n40) );
endmodule

