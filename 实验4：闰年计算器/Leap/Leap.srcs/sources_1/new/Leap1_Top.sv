module Leap1_Top(
    input logic [15:0] SW,
    input logic        CLK100MHZ,
    output logic [15:0] LED,
    output [7:0] AN,
    output [6:0] A2G,
    output  logic LED16_G,
    output  logic LED16_R
    );
    assign LED = SW;
    Leap1 l1(.x(SW),
             .CLK100MHZ(CLK100MHZ),
             .a2g(A2G),
             .an(AN),
             .LED16_G(LED16_G),
            .LED16_R(LED16_R));
endmodule
