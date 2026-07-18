module Green1(
    input  logic [15:0] data,
    output logic [3:0] ans
    );
    logic [3:0] digit;
    always_comb
        begin
            digit[0] = (~data[1]) |(~data[3]) |(~data[5]) |(~data[7]);
            digit[1] = (~data[2]) |(~data[3]) |(~data[6]) |(~data[7]);
            digit[2] = (~data[4]) |(~data[5]) |(~data[6]) |(~data[7]);
            digit[3] = ~(data[8]&data[9]&data[10]&data[11]&data[12]&data[13]&data[14]&data[15]);
            ans[0] = digit[0] ^ digit[1];
            ans[1] = digit[1] ^ digit[2];
            ans[2] = digit[2] ^ digit[3];
            ans[3] = digit[3];
         end
endmodule
