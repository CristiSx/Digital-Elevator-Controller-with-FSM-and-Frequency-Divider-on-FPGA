`timescale 1ns / 1ps
module top(
    input logic [2:0]etaj_cerut,
    input logic clk_100MHz,
    input logic reset,
    
    output logic [7:0] out
    );
    logic clk_2Hz;
    logic wsus;
    logic wjos;
    logic [2:0] wetaj_curent;
    logic wen;
    logic [1:0] wval;
    freq_div freqinit(
    .reset(reset),
    .clk_100MHz(clk_100MHz),
    .clk_2Hz(clk_2Hz)
    );
    
    floor_counter floorinit(
    .clk(clk_100MHz),
    .reset(reset),
    .sus(wsus),
    .jos(wjos),
    .etaj_curent(wetaj_curent)
    
    );
    fsm fsm_init(
    .reset(reset),
    .clk(clk_100MHz),
    .etaj_cerut(etaj_cerut),
    .sus(wsus),
    .jos(wjos),
    .etaj_curent(wetaj_curent),
    .door_cnt_en(wen),
    .door_cnt_val(wval)
    );
    door_counter door_init(
        .reset(reset),
        .clk(clk_100MHz),
        .en(wen),
        .out(wval)
    );
    Decoder dec_init(
    .in(wetaj_curent),
    .out(out)
    );
    
    
endmodule
