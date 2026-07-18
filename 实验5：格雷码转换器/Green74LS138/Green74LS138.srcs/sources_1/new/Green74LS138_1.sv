module Green74LS138_1(
    input  logic [2:0] a,
    input  logic       s1,
    input  logic       s2,
    input  logic       s3,
    output logic [7:0] result
    );
     always_comb
     begin
         if(s1&s2&s3)
            case(a)
                3'b000:  result = 8'b11111110;
                3'b001:  result = 8'b11111101;
                3'b010:  result = 8'b11111011;
                3'b011:  result = 8'b11110111;
                3'b100:  result = 8'b11101111;
                3'b101:  result = 8'b11011111;
                3'b110:  result = 8'b10111111;
                3'b111:  result = 8'b01111111;
            endcase
            else
            result =  8'b11111111;;
    end
endmodule
