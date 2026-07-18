module Leap2(input logic [15:0] x,
             input  logic CLK100MHZ,
             output logic [6:0] a2g,
             output logic [7:0] an,
             output  logic LED16_G,
             output  logic LED16_R
    );
    logic A;
    int first;
    int second;
    int third;
    always_comb
        begin 
        first = (~x[4])&(~x[1])&(~x[0])|(x[4])&(x[1])&(~x[0]);
        second = (~x[7])&(~x[6])&(~x[5])&(~x[4])&(~x[3])&(~x[2])&(~x[1])&(~x[0]);
        third = second & (((~x[12])&(~x[9])&(~x[8])) | (x[12])&(x[9])&(~x[8]));
        A = (first & (~second)) | third;
         end 
            x7seg X7(.x(x),
            .clk(CLK100MHZ),
            .a2g(a2g),
            .an(an),
            .a(A),
            .LED16_G(LED16_G),
            .LED16_R(LED16_R)); 
endmodule

