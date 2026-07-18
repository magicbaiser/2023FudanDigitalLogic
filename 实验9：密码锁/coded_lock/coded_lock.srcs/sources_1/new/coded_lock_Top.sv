`timescale 1ns / 1ps

module coded_lock_Top(
            input logic [7:0] SW,
            input logic BTNU,
            input logic BTNL,
            input logic BTNR,
            input logic BTND,
            input logic BTNC,
            input logic CLK100MHZ,
            output logic LED16_G,
            output logic LED16_R,
            output logic [7:0]LED
    );
    logic clkfirst;
    logic inp;
    logic [1:0] password;
    logic [1:0] result;
    logic clksecond;
    assign inp=BTNU|BTNL|BTNR|BTND;
    
    assign LED[7:0]=SW;
    
    decode d1(.zero(BTNU),
              .one(BTNL),
              .two(BTNR),
              .three(BTND),
              .out(password)
              );
    
    clkDiv c1(.clk(CLK100MHZ),
              .clr(BTNC),
              .clk190Hz(clkfirst)
            );
            
    ClockPulse c2(
                .clk(clkfirst),
                .clr(BTNC),
                .outp(clksecond),
                .inp(inp)
                );
     
     locker l1(.clk(clksecond),
                .clr(BTNC),
                .Din(password),
                .Dout(result),
                .sw(SW)
                );
      
     always_comb
     begin
        if(result==2) 
        begin
        LED16_G=0;
        LED16_R=0;
        end
        if(result == 1)
        begin
        LED16_G= 1;
        LED16_R= 0;
        end
        if(result == 0)
        begin
        LED16_G= 0;
        LED16_R= 1;
        end
     end
      
     
    
endmodule
