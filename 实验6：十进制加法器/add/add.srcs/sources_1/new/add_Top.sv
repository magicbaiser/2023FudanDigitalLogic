module add_Top(
    input logic [15:0] SW,
    input logic        CLK100MHZ,
    output logic [15:0] LED,
    output [7:0] AN,
    output [6:0] A2G
    );
    logic [7:0] A;
    logic [7:0] B;
    logic [7:0] ANS;
    logic [1:0] Cin;
    logic [9:0] Atrans;
    logic [9:0] Btrans;
    logic [9:0] ANStrans;
    assign LED = SW;
    always_comb
    begin
        A[7] = SW[15];
        A[6] = SW[14];
        A[5] = SW[13];
        A[4] = SW[12];
        A[3] = SW[11];
        A[2] = SW[10];
        A[1] = SW[9];
        A[0] = SW[8];
        if(A > 99)
        A = 99;
        B[7] = SW[7];
        B[6] = SW[6];
        B[5] = SW[5];
        B[4] = SW[4];
        B[3] = SW[3];
        B[2] = SW[2];
        B[1] = SW[1];
        B[0] = SW[0];
        if(B > 99)
        B = 99;
     end
     Adder4a1 a1(.a(A[3:0]),
                 .b(B[3:0]),
                 .cin(0),
                 .s(ANS[3:0]),
                 .cf(Cin[0])
                 );
     Adder4a2 a2(.a(A[7:4]),
                 .b(B[7:4]),
                 .cin(Cin[0]),
                 .s(ANS[7:4]),
                 .cf(Cin[1])
                 );
     Bin2BCD8bit1 b1(.b(A),
                     .p(Atrans)
                 );
     Bin2BCD8bit2 b2(.b(B),
                     .p(Btrans)
                 );
     Bin2BCD8bit3 b3(.b(ANS),
                     .p(ANStrans)
                 );
     x7seg        x1(.a(Atrans),
                     .b(Btrans),
                     .ans(ANStrans),                       
                     .clk(CLK100MHZ),
                     .a2g(A2G),
                     .an(AN)
                     );                      
endmodule
