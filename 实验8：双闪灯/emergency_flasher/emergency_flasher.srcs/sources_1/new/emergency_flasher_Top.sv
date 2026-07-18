`timescale 1ns / 1ps
module emergency_flasher_Top(input  logic [15:0] SW,
                             input  logic CLK100MHZ,
                             output logic [15:0] LED
    );
    logic ANS;
    logic nANS;
    logic J;
    logic K;
    logic [24:0] frequency;
    always @(posedge CLK100MHZ)
    frequency <= frequency + 1;
    JK_trigger j1(.clk(frequency[24]),
                  .J(SW[15]),
                  .K(SW[0]),
                  .Q(ANS),
                  .notQ(nANS)
                  );
     light l1(.clk(frequency[24]),
              .ans(ANS),
              .nans(nANS),
              .led(LED)
              );
endmodule
