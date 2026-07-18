module clk60Hz(input  logic clk,
               input  logic clr,
               output logic clk60Hz
    );
    parameter N = 1666666;
    logic [31:0] frequency;
    always @(posedge clk, posedge clr)
    if(clr == 1) frequency <= 0;
    else
        begin
            clk60Hz <= 0;
            if(frequency < N ) frequency <= frequency + 1;
            else
                begin
                    frequency <= 0;
                    clk60Hz <= 1;
                end
   end
endmodule
