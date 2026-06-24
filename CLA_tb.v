`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/24/2026 11:31:10 AM
// Design Name: 
// Module Name: CLA_tb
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


module CLA_tb;

reg [3:0] A,B;
reg Cin;
wire [3:0] Sum;
wire Cout;

CL_adder dut(.A(A),.B(B),.Cin(Cin), .S(Sum), .Cout(Cout)); 

initial 
  begin
      $monitor("A=%b, B=%b, Cin=%b, Sum= %b, Cout=%b", A,B, Cin, Sum, Cout);

      #5; A= 4'b0000; B=4'b1111; Cin=0;
      #5; A= 4'b1010; B= 4'b1011; Cin=0;
      #5; $finish;
  end
  
endmodule
