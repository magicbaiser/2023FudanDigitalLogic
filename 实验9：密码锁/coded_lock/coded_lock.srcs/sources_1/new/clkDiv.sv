`timescale 1ns / 1ps
module clkDiv(input  logic clk,
              input  logic clr,
              output logic clk190Hz
    );
    logic [30:0] frequency;
    always @(posedge clk)
    begin
        if(clr == 1) frequency <= 0;
        else frequency <= frequency + 1;
    end
    assign clk190Hz = frequency[19];
endmodule
