module x7seg(   input   logic [15:0] x,
                input   logic        clk,
                output  logic [6:0]  a2g,
                output  logic [7:0]  an,
                output  logic        dp);
    logic [7:0] s;
    logic [7:0] digit;
    logic [19:0] clkdiv;
    
    assign dp = 1;
    assign s = clkdiv[19:17];
    
    
    always_comb
        case(s)
            0:  digit = x[3:0];
            1:  digit = x[7:4];
            2:  digit = x[11:8];
            3:  digit = x[15:12];
            4:  digit = 4;
            5:  digit = 3;
            6:  digit = 0;
            7:  digit = 0;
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
