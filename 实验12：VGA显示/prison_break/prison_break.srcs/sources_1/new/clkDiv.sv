module clkDiv(
    input    logic clk,
    input    logic clr,
    output   logic clk50MHz
    );
    logic [1:0] q;
    always @(posedge clk, posedge clr)
        if(clr==1) q <= 0;
        else       q <= q + 1;
    assign clk50MHz = q[0];
endmodule
