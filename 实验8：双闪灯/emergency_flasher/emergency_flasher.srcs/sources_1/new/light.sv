`timescale 1ns / 1ps
module light(input  logic clk,
             input  logic ans,
             input  logic nans,
             output logic [15:0] led
    );
    always_comb
    begin
    led[0] = 0;
    led[1] = 0;
    led[2] = 0;
    led[3] = 0;
    led[4] = 0;
    led[5] = 0;
    led[6] = 0;
    led[7] = 0;
    led[8] = 0;
    led[9] = 0;
    led[10] = 0;
    led[11] = 0;
    led[12] = 0;
    led[13] = 0;
    led[14] = 0;
    led[15] = 0;
            if(ans == 1)
            begin
                led[1] = 1;
                led[3] = 1;
                led[5] = 1;
                led[7] = 1;
                led[9] = 1;
                led[11] = 1;
                led[13] = 1;
                led[15] = 1;
           end
           if(nans == 1)
           begin
                led[0] = 1;
                led[2] = 1;
                led[4] = 1;
                led[6] = 1;
                led[8] = 1;
                led[10] = 1;
                led[12] = 1;
                led[14] = 1;
           end
    end
endmodule
