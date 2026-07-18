module ALU4(
    input  logic [3:0] A,
    input  logic [3:0] B,
    input  logic Cin,
    input  logic M,
    input logic [1:0] c,
    input  logic CLK100MHZ,
    output logic [6:0] a2g,
    output logic [7:0] an
);
    logic [3:0] F;
    logic Cout;
    logic [4:0] mid;
    always_comb
    begin
        case(c)
        0:begin
        if(M == 0)
        F = ~A;
        else
        begin
            mid = {1'B0, A} + {1'B0, B}+ Cin;
            F = mid[3:0];
            Cout = mid[4];
        end
        end
        1:begin
        if(M == 0)
        F = A&B;
        else
        begin
            mid = {1'B0, A} - {1'B0,B}-Cin;
            F = mid[3:0];
            Cout = mid[4];
        end
        end
        2:begin
        if(M == 0)
        F = A | B;
        end
        3:begin
        if(M == 0)
        F = A ^ B;
       end
       endcase
    end
    X7Seg X7(.a(A),
             .b(B),
             .f(F),
             .Cin(Cin),
             .Cout(Cout),
             .M(M),
             .c(c),
             .clk(CLK100MHZ),
             .a2g(a2g),
             .an(an));
endmodule
