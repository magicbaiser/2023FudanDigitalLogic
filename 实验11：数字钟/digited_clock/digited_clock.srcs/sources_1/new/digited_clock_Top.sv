module digited_clock_Top(
    input  logic BTNC,
    input  logic CLK100MHZ,
    output logic [7:0] AN,
    output logic [6:0] A2G
    );
    logic clkone;
    logic [7:0] outtime1;
    logic [7:0] outtime2;
    logic [7:0] outtime3;
    logic clr1;
    logic clr2;
    logic clr3;
    logic [31:0] ANS;
    assign clr1 = (outtime1==8'b00111110)||BTNC;
    assign clr2 = (outtime2==8'b00111110)||BTNC;
    assign clr3 = (outtime3==8'b00011000)||BTNC;
    clkDiv c1(.clk(CLK100MHZ),
              .clr(BTNC),
              .clkdiv(clkone)
              );
    TimeCounter1 t1(.Clk(clkone),
                    .Clear(clr1),
                    .out(outtime1)
                    );
    TimeCounter2 t2(.Clk(clr1),
                    .Clear(clr2),
                    .out(outtime2)
                    );
    TimeCounter3 t3(.Clk(clr2),
                    .Clear(clr3),
                    .out(outtime3)
                    );
    Bin2BCD8bit1 b1(.b(outtime1),
                    .p(ANS[7:0])
                    );     
    Bin2BCD8bit2 b2(.b(outtime2),
                    .p(ANS[19:12])
                    ); 
    Bin2BCD8bit3 b3(.b(outtime3),
                    .p(ANS[31:28])
                    );
    x7seg x1(.clk(CLK100MHZ),
             .clr(BTNC),
             .ans(ANS),
             .a2g(A2G),
             .an(AN)
             );
endmodule
