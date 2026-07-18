`timescale 1ns / 1ps
module decode(
    input logic zero,
    input logic one,
    input logic two,
    input logic three,
    output logic [1:0]out
    );
    
    always_comb
    begin
        if(zero==1) out=2'b00;
        if(one==1)  out=2'b01;
        if(two==1)  out=2'b10;
        if(three==1) out=2'b11;
    end
    
endmodule
