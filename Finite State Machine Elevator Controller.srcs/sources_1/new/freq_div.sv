`timescale 1ns / 1ps
module freq_div(
     input logic reset,
     input logic clk_100MHz,
     
     output logic clk_2Hz
    );
    logic [31:0] count;
    logic [31:0] max_count;
    assign max_count = 25000000;
    always_ff @(posedge clk_100MHz, posedge reset) begin
        if(reset == 1) begin
            count <= 0;
            clk_2Hz <= 0;
        end 
        else begin
            if(count == max_count-1) begin
            clk_2Hz <= ~clk_2Hz;
            count <= 0;
            end
            else begin
                count <= count + 1;
                
             end
        end
    end
endmodule
