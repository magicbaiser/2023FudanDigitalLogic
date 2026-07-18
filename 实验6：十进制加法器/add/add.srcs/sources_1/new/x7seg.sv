module x7seg(   
                input   logic        clk,
                input   logic [9:0]  a,
                input   logic [9:0]  b,
                input   logic [9:0]  ans,
                output  logic [6:0]  a2g,
                output  logic [7:0]  an);
    logic [2:0] s;
    logic [7:0] digit;
    logic [19:0] clkdiv;
    
    assign s = clkdiv[19:17];
    
    
    always_comb
        case(s)
            0:  digit = ans[3:0];
            1:  digit = ans[7:4];
            2:  digit = ans[9:8];
            3:  digit = 16;
            4:  digit = b[3:0];
            5:  digit = b[7:4];
            6:  digit = a[3:0];
            7:  digit = a[7:4];
            default: digit = 1;
        endcase
    always_comb
        case(s)
            0:  an = 8'b11111110;
            1:  an = 8'b11111101;
            2:  an = 8'b11111011;
            3:  an = 8'b11110111;
            4:  an = 8'b11101111;
            5:  an = 8'b11011111;
            6:  an = 8'b10111111;
            7:  an = 8'b01111111;
            default: an = 8'b11111111;
        endcase
    always @(posedge clk)
    clkdiv <= clkdiv + 1;
    Hex7Seg s7(.x(digit), .a2g(a2g));
endmodule

