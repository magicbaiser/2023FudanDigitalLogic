module ALU4_Top(
    input logic [15:0] SW,
    input logic        CLK100MHZ,
    output logic [15:0] LED,
    output [7:0] AN,
    output [6:0] A2G 
    );
   assign LED=SW;
    
    ALU4 a1(.A(SW[3:0]),
    .B(SW[7:4]),
    .Cin(SW[8]),
    .M(SW[15]),
    .c(SW[14:13]),
    .a2g(A2G),
    .an(AN),
    .CLK100MHZ(CLK100MHZ));
endmodule
