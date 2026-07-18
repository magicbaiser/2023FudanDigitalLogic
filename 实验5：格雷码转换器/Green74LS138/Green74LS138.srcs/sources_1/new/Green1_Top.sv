module Green1_Top(
    input logic [15:0] SW,
    input logic        CLK100MHZ,
    output logic [15:0] LED,
    output [7:0] AN,
    output [6:0] A2G
    );
    logic [15:0] Result;
    logic [3:0]  ANS;
    assign LED = SW;
    
    Green74LS138_1 G1(.a(SW[14:12]),
                      .s1(1),
                      .s2(1),
                      .s3(1),
                      .result(Result[7:0])
                      );
    Green74LS138_2 G2(.a(SW[14:12]),
                      .s1(SW[15]),
                      .s2(1),
                      .s3(1),
                      .result(Result[15:8])
                      );
            Green1  G3(.data(Result),
                       .ans(ANS)
                       );
            x7seg   x1(.x(SW[15:12]),
                        .clk(CLK100MHZ),
                        .a2g(A2G),
                        .an(AN),
                        .ans(ANS)
                        );             
endmodule
