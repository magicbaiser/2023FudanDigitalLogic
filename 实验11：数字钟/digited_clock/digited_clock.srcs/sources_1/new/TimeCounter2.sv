module TimeCounter2(
    input  logic Clk,
    input  logic Clear,
    output logic [7:0] out
    );
    logic [7:0] Dataout;
    always_ff @(posedge Clk, posedge Clear)
    begin
        if(Clear == 1)  Dataout <= 0;
        else    Dataout <= Dataout + 1;
    end
    assign out = Dataout;
endmodule
