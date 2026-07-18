module x7seg(   input   logic [15:0] x,
                input   logic        clk,
                output  logic LED16_G,
                output  logic LED16_R,
                output  logic a,
                output  logic [6:0]  a2g,
                output  logic [7:0]  an);
    logic [1:0] s;
    logic [7:0] digit;
    logic [19:0] clkdiv;
    
    assign s = clkdiv[19:18];
    
    
    always_comb
        case(s)
            0:  digit = x[3:0];
            1:  digit = x[7:4];
            2:  digit = x[11:8];
            3:  digit = x[15:12];
            default: digit = 1;
        endcase
    always_comb
        case(s)
            0:  an = 8'b11111110;
            1:  an = 8'b11111101;
            2:  an = 8'b11111011;
            3:  an = 8'b11110111;
            default: an = 8'b11111111;
        endcase
    always_comb
        begin
            LED16_G = 0;
            LED16_R = 0;
            if(a == 1) LED16_G = 1;
            if(a == 0) LED16_R = 1;
         end
    always @(posedge clk)
    clkdiv <= clkdiv + 1;
    Hex7Seg s7(.x(digit), .a2g(a2g));
endmodule