module Bin2BCD8bit1(
    input  logic [7:0] b,
    output logic [9:0] p);
    
    logic [17:0] z;
    integer i;
    
    always_comb
    begin
        for(i=0; i<=17; i=i+1)
            z[i] = 0;
        z[10:3] = b;
        
        repeat(5)
        begin
            if(z[11:8] >=5) z[11:8] = z[11:8] + 3;
            if(z[15:12]>=5) z[15:12] = z[15:12] + 3;
            z[17:1] = z[16:0];
        end
        p = z[17:8];
     end
endmodule
