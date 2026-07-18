module x7seg(   
                input   logic        clk,
                input   logic [31:0] ans,
                input   logic        clr,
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
            2:  digit = 5'b10010;
            3:  digit = ans[15:12];
            4:  digit = ans[19:16];
            5:  digit = 5'b10010;
            6:  digit = ans[27:24];
            7:  digit = ans[31:28];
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
    always @(posedge clk,posedge clr)
    if(clr == 1)    clkdiv <= 0;
    else    clkdiv <= clkdiv + 1;
    Hex7Seg s7(.x(digit), .a2g(a2g));
endmodule