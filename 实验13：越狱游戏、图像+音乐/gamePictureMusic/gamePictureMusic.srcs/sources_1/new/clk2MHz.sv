module clk2MHz(input  logic clk,
               output logic clk2MHz
    );
    parameter N = 50;
    logic [31:0] frequency;
    always @(posedge clk)
        begin
            clk2MHz <= 0;
            if(frequency < N ) frequency <= frequency + 1;
            else
                begin
                    frequency <= 0;
                    clk2MHz <= 1;
                end
   end
endmodule
