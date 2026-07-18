`timescale 1ns / 1ps
module heart(
    input  logic clk,
    input  logic clk1,
    output logic [6:0] a2g,
    output logic [7:0] an
    );
    logic [1:0] state;
    logic [1:0] count;
    logic x;
    logic [19:0] clkdiv;
    always_ff @(posedge clk1)
    clkdiv <= clkdiv+1;
    assign x = clkdiv[19];
    parameter S0 = 2'b00,S1 = 2'b01, S2 = 2'b10 , S3 = 2'b11;
    always_comb
    case(state)
    S0: begin
            if(x == 0)
            begin
                an = 8'b11111011;
                a2g = 7'b1001111;
            end
            if(x == 1)
            begin
                an = 8'b11111101;
                a2g = 7'b1111001;
            end
        end
    S1: begin
        if(x == 0)
            begin
                an = 8'b11111011;
                a2g = 7'b1111001;
            end
            if(x == 1)
            begin
                an = 8'b11111101;
                a2g = 7'b1001111;
            end
        end
     S2:begin
            if(x == 0)
            begin
                an = 8'b11110111;
                a2g = 7'b1111001;
            end
            if(x == 1)
            begin
                an = 8'b11111110;
                a2g = 7'b1001111;
            end
        end
     S3:begin
            if(x == 0)
            begin
                an = 8'b11111011;
                a2g = 7'b1111001;
            end
            if(x == 1)
            begin
                an = 8'b11111101;
                a2g = 7'b1001111;
            end
        end
     endcase
    always_ff @(posedge clk)
    case(state) 
        S0:if(count < 3) begin count <= count + 1; state <= S0; end
           else          begin state<= S1; count <=0;           end
        S1:if(count < 3) begin count <= count + 1; state <= S1; end
           else          begin state<= S2; count <=0;           end
        S2:if(count < 3) begin count <= count + 1; state <= S2;  end
           else          begin state<= S3; count <=0;           end
        S3:if(count < 3) begin count <= count + 1; state <= S3;  end
           else          begin state<= S0; count <=0;           end
    endcase
endmodule
