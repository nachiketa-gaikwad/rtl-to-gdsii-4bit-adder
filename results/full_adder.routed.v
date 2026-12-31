// IC Compiler II Version V-2023.12-SP5 Verilog Writer
// Generated on 10/24/2026 at 17:25:10
// Library Name: FULL_ADDER_LIB
// Block Name: full_adder
// User Label: 
// Write Command: write_verilog ./results/full_adder.routed.v
module full_adder ( A , B , C_in , C_out , Clock , Sum ) ;
input  [3:0] A ;
input  [3:0] B ;
input  C_in ;
output C_out ;
input  Clock ;
output [3:0] Sum ;

wire [3:0] reg1 ;
wire [3:1] reg2 ;

DFFX1_RVT \Sum_reg[1] ( .D ( N6 ) , .CLK ( ctosc_drc_0 ) , .Q ( Sum[1] ) ) ;
DFFX1_RVT \Sum_reg[0] ( .D ( N5 ) , .CLK ( ctosc_drc_0 ) , .Q ( Sum[0] ) ) ;
DFFX1_RVT \Sum_reg[2] ( .D ( N7 ) , .CLK ( ctosc_drc_0 ) , .Q ( Sum[2] ) ) ;
DFFX1_RVT C_out_reg ( .D ( N9 ) , .CLK ( ctosc_drc_0 ) , .Q ( C_out ) ) ;
DFFX1_RVT \Sum_reg[3] ( .D ( N8 ) , .CLK ( ctosc_drc_0 ) , .Q ( Sum[3] ) ) ;
DFFX1_RVT \reg2_reg[3] ( .D ( B[3] ) , .CLK ( ctosc_drc_0 ) , .Q ( reg2[3] ) ) ;
DFFX1_RVT \reg2_reg[2] ( .D ( B[2] ) , .CLK ( ctosc_drc_0 ) , .Q ( reg2[2] ) ) ;
DFFX1_RVT \reg2_reg[1] ( .D ( B[1] ) , .CLK ( ctosc_drc_0 ) , .Q ( reg2[1] ) ) ;
DFFX1_RVT \reg1_reg[3] ( .D ( A[3] ) , .CLK ( ctosc_drc_0 ) , .Q ( reg1[3] ) ) ;
DFFX1_RVT \reg1_reg[2] ( .D ( A[2] ) , .CLK ( ctosc_drc_0 ) , .Q ( reg1[2] ) ) ;
DFFX1_RVT \reg1_reg[1] ( .D ( A[1] ) , .CLK ( ctosc_drc_0 ) , .Q ( reg1[1] ) ) ;
DFFX1_RVT \reg1_reg[0] ( .D ( A[0] ) , .CLK ( ctosc_drc_0 ) , .Q ( reg1[0] ) , 
    .QN ( n50 ) ) ;
DFFX1_RVT \reg2_reg[0] ( .D ( B[0] ) , .CLK ( ctosc_drc_0 ) , .QN ( n52 ) ) ;
DFFX1_RVT c_in_reg ( .D ( C_in ) , .CLK ( ctosc_drc_0 ) , .QN ( n51 ) ) ;
INVX0_RVT gre_a_INV_63_inst_311 ( .A ( tmp_net3 ) , .Y ( gre_a_INV_63_0 ) ) ;
INVX0_RVT U5 ( .A ( n29 ) , .Y ( n25 ) ) ;
XOR2X1_RVT U6 ( .A1 ( n41 ) , .A2 ( n40 ) , .Y ( N6 ) ) ;
XNOR2X1_RVT U7 ( .A1 ( n36 ) , .A2 ( n35 ) , .Y ( N7 ) ) ;
INVX0_RVT U8 ( .A ( n1 ) , .Y ( n22 ) ) ;
OAI21X1_RVT U9 ( .A1 ( n37 ) , .A2 ( n41 ) , .A3 ( n38 ) , .Y ( n36 ) ) ;
OA21X1_RVT U10 ( .A1 ( n50 ) , .A2 ( n31 ) , .A3 ( n30 ) , .Y ( n41 ) ) ;
NOR2X0_RVT U11 ( .A1 ( reg1[3] ) , .A2 ( reg2[3] ) , .Y ( n29 ) ) ;
OR2X1_RVT U12 ( .A1 ( n52 ) , .A2 ( n51 ) , .Y ( n30 ) ) ;
OA21X1_RVT U13 ( .A1 ( n38 ) , .A2 ( gre_a_INV_63_0 ) , .A3 ( n33 ) , 
    .Y ( n1 ) ) ;
NBUFFX2_RVT ctosc_drc_inst_274 ( .A ( Clock ) , .Y ( ctosc_drc_0 ) ) ;
INVX0_RVT ctmTdsLR_1_305 ( .A ( tmp_net2 ) , .Y ( n37 ) ) ;
OR2X1_RVT ctmTdsLR_2_306 ( .A1 ( reg2[1] ) , .A2 ( reg1[1] ) , 
    .Y ( tmp_net2 ) ) ;
OR2X1_RVT ctmTdsLR_2_308 ( .A1 ( reg2[2] ) , .A2 ( reg1[2] ) , 
    .Y ( tmp_net3 ) ) ;
NOR2X0_RVT U32 ( .A1 ( gre_a_INV_63_0 ) , .A2 ( n37 ) , .Y ( n23 ) ) ;
AOI21X1_RVT U33 ( .A1 ( n24 ) , .A2 ( n23 ) , .A3 ( n22 ) , .Y ( n28 ) ) ;
AND2X1_RVT U34 ( .A1 ( n52 ) , .A2 ( n51 ) , .Y ( n31 ) ) ;
INVX0_RVT U35 ( .A ( n31 ) , .Y ( n20 ) ) ;
NAND2X0_RVT U36 ( .A1 ( n20 ) , .A2 ( n30 ) , .Y ( n21 ) ) ;
XNOR2X1_RVT U37 ( .A1 ( n21 ) , .A2 ( reg1[0] ) , .Y ( N5 ) ) ;
OAI21X1_RVT U38 ( .A1 ( n50 ) , .A2 ( n31 ) , .A3 ( n30 ) , .Y ( n24 ) ) ;
NAND2X0_RVT U39 ( .A1 ( reg1[1] ) , .A2 ( reg2[1] ) , .Y ( n38 ) ) ;
NAND2X0_RVT U40 ( .A1 ( reg1[2] ) , .A2 ( reg2[2] ) , .Y ( n33 ) ) ;
NAND2X0_RVT U41 ( .A1 ( reg1[3] ) , .A2 ( reg2[3] ) , .Y ( n27 ) ) ;
AND2X1_RVT U42 ( .A1 ( n25 ) , .A2 ( n27 ) , .Y ( n26 ) ) ;
XNOR2X2_RVT U43 ( .A1 ( n28 ) , .A2 ( n26 ) , .Y ( N8 ) ) ;
OAI21X2_RVT U44 ( .A1 ( n29 ) , .A2 ( n28 ) , .A3 ( n27 ) , .Y ( N9 ) ) ;
NAND2X0_RVT U46 ( .A1 ( tmp_net3 ) , .A2 ( n33 ) , .Y ( n35 ) ) ;
INVX0_RVT U47 ( .A ( n37 ) , .Y ( n39 ) ) ;
NAND2X0_RVT U48 ( .A1 ( n39 ) , .A2 ( n38 ) , .Y ( n40 ) ) ;
endmodule


