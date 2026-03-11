`timescale 1ns / 1ps
module door_counter(
       input logic clk,
       input logic reset,
       input logic en,
       
       output logic [1:0] out
    );
    always_ff @(posedge clk, posedge reset) begin
        if(reset == 1) begin
            out <=0;
        end
        else begin
            if(en == 1) begin
                out<=out+1;
            end
            else if(en == 0) begin
                out <=0;
            end        
        end
    end
endmodule
