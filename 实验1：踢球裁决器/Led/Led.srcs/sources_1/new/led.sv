`timescale 1ns / 1ps

module led(
    input logic [15:0] SW,
    output logic [15:0] LED);
    
    assign LED[15] = SW[15];
    assign LED[0] = SW[0];
    assign LED[8] = (LED[15] == 1 && LED[0] == 1) ? 1:0;
endmodule
