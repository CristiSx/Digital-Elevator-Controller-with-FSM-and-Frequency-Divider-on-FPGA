`timescale 1ns / 1ps

module testbench();

logic clk_100MHz;
logic reset;
logic [2:0] etaj_cerut;

logic [7:0] out;

top inst_top(.*);

initial begin
    clk_100MHz=0;
    forever begin
        #5 clk_100MHz=~clk_100MHz;
    end
end

initial begin
    #10 reset=1;
    #10 reset=0;
end

initial begin
    #20 etaj_cerut=6;
    #130 etaj_cerut=4;
    #130 etaj_cerut=2;
    #130 etaj_cerut=3;
    #130 etaj_cerut=5;
end

endmodule