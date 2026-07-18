module traffic(      input  logic clk3,
                     input  logic clr,
                     output logic ledr1,
                     output logic ledr2,
                     output logic ledy1,
                     output logic ledy2,
                     output logic ledg1,
                     output logic ledg2
    );
    logic [1:0] state;
    logic [5:0] count;
    parameter  S0=2'b00, S1=2'b01, S2=2'b10, S3=2'b11;
    parameter  Sec15 = 6'b001110,
                Sec45 = 6'b101100;
    always_ff @(posedge clk3, posedge clr)
    begin
        if(clr == 1)               begin state<=S0; count<=0;       end
        else
            case(state)
                S0: if(count<Sec45) begin state<=S0; count<=count+1; end
                    else           begin state<=S1; count<=0;       end
                S1: if(count<Sec15) begin state<=S1; count<=count+1; end
                    else           begin state<=S2; count<=0;       end
                S2: if(count<Sec45) begin state<=S2; count<=count+1; end
                    else           begin state<=S3; count<=0;       end
                S3: if(count<Sec15) begin state<=S3; count<=count+1; end
                    else           begin state<=S0; count<=0;       end
           endcase
     end
     always_comb
        case(state)
            S0:begin     ledg1=1;ledr2=1;ledr1=0;ledg2=0;ledy1=0;ledy2=0; end
            S1:begin     ledg1=0;ledr2=1;ledr1=0;ledg2=0;ledy1=1;ledy2=0; end
            S2:begin     ledg1=0;ledr2=0;ledr1=1;ledg2=1;ledy1=0;ledy2=0; end
            S3:begin     ledg1=0;ledr2=0;ledr1=1;ledg2=0;ledy1=0;ledy2=1; end
            default:    begin   ledg1=0;ledr2=0;ledr1=0;ledg2=0;ledy1=0;ledy2=0; end
        endcase
endmodule
