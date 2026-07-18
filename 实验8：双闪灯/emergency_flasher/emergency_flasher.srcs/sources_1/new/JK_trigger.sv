`timescale 1ns / 1ps
module JK_trigger(input logic clk,
                  input logic J, K,
                  output logic Q, notQ
    );
    logic d;
    assign d = (J & notQ) + (~K & Q);
    D_trigger d1(.d(d),
                 .clk(clk),
                 .q(Q),
                 .notq(notQ)
                 );
endmodule
