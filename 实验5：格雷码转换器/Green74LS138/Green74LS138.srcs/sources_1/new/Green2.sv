module Green2(input logic [3:0] data,
output logic [3:0] result
    );
    always_comb
    begin
        result[3] = data[3];
        result[2] = data[3]^data[2];
        result[1] = data[2]^data[1];
        result[0] = data[1]^data[0];
     end
endmodule
