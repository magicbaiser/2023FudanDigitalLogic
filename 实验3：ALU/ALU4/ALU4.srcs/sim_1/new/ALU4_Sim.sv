`timescale 1ns / 1ps
module ALU4_Sim( );
    logic [3:0] a;
    logic [3:0] b;
    logic [1:0] c;
    logic       M;
    logic       cin;
    ALU4 A4(.A(a),
            .B(b),
            .c(c),
            .M(M),
            .Cin(cin));
    initial
    begin
        #0  M = 0; c = 2'b00; cin = 1;
        #10  a='hc; b='hd;
     end   
endmodule
