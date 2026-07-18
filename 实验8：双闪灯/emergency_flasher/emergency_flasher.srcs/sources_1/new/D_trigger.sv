`timescale 1ns / 1ps
module D_trigger(input  logic clk,
                 input  logic d,
                 output logic q,
                 output logic notq
    );
    always_ff @(posedge clk)
    begin
        q <= d;
        notq <= ~d;
    end
endmodule
