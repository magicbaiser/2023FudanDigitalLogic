module multiple_Top(
    input logic [15:0] SW,
    input logic        CLK100MHZ,
    output logic [15:0] LED,
    output [7:0] AN,
    output [6:0] A2G
    );
    logic [3:0] A;
    logic [3:0] B;
    logic [7:0] ANS;
    logic [9:0] ANStrans;
    assign LED = SW;
    always_comb
    begin
        A = SW[15:12];
        if(A > 9)
        A = 9;
        B = SW[3:0];
        if(B > 9)
        B = 9;
     end
     mult_gen_0 m1(.A(A),
                   .B(B),
                   .P(ANS),
                   .CLK(CLK100MHZ)
                   );
          Bin2BCD8bit1 b1(.b(ANS),
                     .p(ANStrans)
                 );  
          x7seg        x1(.a(A),
                     .b(B),
                     .ans(ANStrans),                       
                     .clk(CLK100MHZ),
                     .a2g(A2G),
                     .an(AN)
                     );               
endmodule
