module rotatingLED_Top(
    input  logic CLK100MHZ,
    input  logic BTNC,
    output logic LED17_R,
    output logic LED16_B
    );
    logic clk6Hz;
    Clk6Hz C6(CLK100MHZ, clk6Hz);
    rotatingLED A1(.clk(clk6Hz),
                    .reset(!BTNC),
                    .RedLED(LED17_R),
                    .BlueLED(LED16_B));
endmodule
