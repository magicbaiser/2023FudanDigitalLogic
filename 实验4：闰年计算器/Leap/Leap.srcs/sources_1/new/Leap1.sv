module Leap1(input logic [15:0] x,
             input  logic CLK100MHZ,
             output logic [6:0] a2g,
             output logic [7:0] an,
             output  logic LED16_G,
             output  logic LED16_R
    );
    logic A;
    int num; 
    always_comb
        begin 
        num = x[15:12] * 1000 + x[11:8] * 100 + x[7:4] * 10 + x[3:0];
            if(num%4 == 0 && num%100 !=0 || num%400 == 0)
                A =1;
            else
                A = 0;
         end 
            x7seg X7(.x(x),
            .clk(CLK100MHZ),
            .a2g(a2g),
            .an(an),
            .a(A),
            .LED16_G(LED16_G),
            .LED16_R(LED16_R)); 
endmodule
