`timescale 1ns / 1ps
module clkDiv(input  logic clk,
              input  logic clr,
              output logic clkdiv
    );
    parameter max = 100000000;
    logic [31:0] frequency;
    always @(posedge clk,posedge clr)
    if(clr == 1) frequency <= 0;
    else 
        begin
            clkdiv <= 0;
            if(frequency < max - 1) frequency <= frequency + 1;
            else
                begin
                    frequency <= 0;
                    clkdiv <= 1;
                end
         end
endmodule
