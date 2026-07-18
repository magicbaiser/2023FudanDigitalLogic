module heart_Top(
    input  logic CLK100MHZ,
    output logic [7:0] AN,
    output logic [6:0] A2G
    );
    logic [6:0] light;
    logic [7:0] an;
    logic clk;
    clkDiv c2(.clk(CLK100MHZ),
              .clr(0),
              .clkdiv(clk)
              );
    heart  h1(.clk(clk),
              .clk1(CLK100MHZ),
              .a2g(light),
              .an(an)
              );
    assign AN = an;
    assign A2G= light;
endmodule
