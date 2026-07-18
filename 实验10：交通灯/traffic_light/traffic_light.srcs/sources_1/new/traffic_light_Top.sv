module traffic_light_Top(
    input  logic CLK100MHZ,
    input  logic BTNC,
    output logic LED16_G,
    output logic LED16_B,
    output logic LED16_R,
    output logic LED17_G,
    output logic LED17_B,
    output logic LED17_R
    );
    
    logic clk3Hz;
    
    clkDiv c1(.clk(CLK100MHZ),
              .clr(BTNC),
              .clkdiv(clk3Hz)
              );
    traffic       t1(.clk3(clk3Hz),
                     .clr(BTNC),
                     .ledr1(LED16_R),
                     .ledr2(LED17_R),
                     .ledy1(LED16_B),
                     .ledy2(LED17_B),
                     .ledg1(LED16_G),
                     .ledg2(LED17_G)
                     );
endmodule
