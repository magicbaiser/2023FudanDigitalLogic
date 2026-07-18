module Green2_Top(
    input logic [15:0] SW,
    input logic        CLK100MHZ,
    output logic [15:0] LED,
    output [7:0] AN,
    output [6:0] A2G
    );
    logic [3:0] ANS;
    assign LED =SW;
            Green2  G4(.data(SW[15:12]),
                        .result(ANS)
                       );
            x7seg   x1(.x(SW[15:12]),
                        .clk(CLK100MHZ),
                        .a2g(A2G),
                        .an(AN),
                        .ans(ANS)
                        );             
endmodule
