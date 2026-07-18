module X7Seg(   input   logic [3:0]  a,
                input   logic [3:0]  b,
                input   logic [3:0]  f,
                input   logic        Cin,
                input   logic        Cout,
                input   logic        M,
                input   logic [1:0]  c,
                input   logic        clk,
                output  logic [6:0]  a2g,
                output  logic [7:0]  an);
    logic [3:0] s;
    logic [4:0] digit;
    logic [19:0] clkdiv;
    
    assign s = clkdiv[19:17];
    always_comb
        case(s)
            0:  an = 8'b11111110;
            1:  begin
            if(M==0)
            an = 8'b11111111;
            else
            an = 8'b11111101;
            end
            2:  an = 8'b11111011;
            3:  begin
            if(M==1)
            an = 8'b11110111;
            else
            an = 8'b11111111;
            end
            4:  begin
            if(M==1)
            an = 8'b11101111;
            else
            an = 8'b11111111;
            end
            5:  begin
            if(M==0&&c==0)
            an = 8'b11111111;
            else
            an = 8'b11011111;
            end
            6:  begin
            if(M==1)
            an = 8'b10111111;
            else
            an = 8'b11111111;
            end
            7:  an = 8'b01111111;
            default: an = 8'b11111111;
        endcase
     always_comb
        case(s)
            0:  digit = f[3:0];
            1:  begin
            if(Cout == 1)
                digit = 1;
            else
                digit = 0;
            end
            2:  digit = 16;
            3:  digit = Cin;
            4:  begin
            if(c==0)
            digit = 17;
            else
            digit = 18;
            end
            5:  digit = b[3:0];
            6:  begin
            if(c==0)
            digit = 17;
            else
            digit = 18;
            end
            7:  digit = a[3:0];
        endcase
    always @(posedge clk)
    clkdiv <= clkdiv + 1;
    Hex7Seg s7(.x(digit), .a2g(a2g));
endmodule
