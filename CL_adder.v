`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/24/2026 11:08:56 AM
// Design Name: 
// Module Name: CL_adder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module CL_adder(S, Cout, A, B, Cin);

input [3:0] A, B;
input Cin;
output [3:0] S;
output Cout;

wire p0, p1, p2, p3,g0, g1, g2, g3, c1, c2, c3;

//pi and gi generator

assign p0=A[0]^B[0], p1=A[1]^B[1], p2=A[2]^B[2], p3=A[3]^B[3];
assign g0=A[0]&B[0], g1=A[1]&B[1], g2=A[2]&B[2], g3=A[3]&B[3];

//4-bit CLA circuit

assign c1= g0|(p0 & Cin),  c2= g1|(p1 & (g0|(p0 & Cin))), 
       c3= g2|(p2 & (g1|(p1 & (g0|(p0 & Cin))))),
       Cout= g3|(p3&(g2|(p2 & (g1|(p1 & (g0|(p0 & Cin))))))) ;
       
// Sum circuit

assign S[0] = p0^Cin,
       S[1] = p1^c1,
       S[2] = p2^c2,
       S[3] = p3^c3;
       
endmodule
