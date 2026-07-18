`timescale 1ns / 1ps
module Green74LS138_sim(

    );    
    logic [3:0] sw;
    logic [3:0] ans;
    
    Green2 A(.data(sw),
            .result(ans));
    
    initial
    begin
        #20 sw=4'b0000;
        #20 sw=4'b0001;
        #20 sw=4'b0010;
        #20 sw=4'b0011;
        #20 sw=4'b0100;
        #20 sw=4'b0101;
        #20 sw=4'b0110;
        #20 sw=4'b0111;
        #20 sw=4'b1000;
        #20 sw=4'b1001;
        #20 sw=4'b1010;
        #20 sw=4'b1011;
        #20 sw=4'b1100;
        #20 sw=4'b1101;
        #20 sw=4'b1110;
        #20 sw=4'b1111;
    
    end
endmodule
