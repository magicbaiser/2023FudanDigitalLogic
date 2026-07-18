module Adder4a2(
    input  logic [3:0] a,
    input  logic [3:0] b,
    input  logic       cin,
    output logic [3:0] s,
    output logic cf
    );
    logic [4:0] c;
    assign c[0] = cin;
    assign s = a ^b^c[3:0];
    assign c[4:1] = a & b | c[3:0] & (a^b);
    assign cf = c[4];
endmodule
