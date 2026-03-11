`timescale 1ns / 1ps
module fsm(
    input logic clk,
    input logic reset,
    input logic [2:0]etaj_cerut,
    input logic [2:0]etaj_curent,
    input logic [1:0]door_cnt_val,
    
    output logic door_cnt_en,
    output logic sus,
    output logic jos
    );
    
    localparam idle = 3'b000;
    localparam doorclose = 3'b001;
    localparam movedown = 3'b010;
    localparam moveup = 3'b011;
    localparam dooropen = 3'b100;
    logic [1:0] state, state_next;

        always_ff @(posedge clk, posedge reset) begin
            if(reset == 1) begin
                state <= idle;
                end
            else
            begin
                state <= state_next;
                end
        end
    always_comb begin
    state_next = state;
    case(state)
        idle: begin
                if(etaj_curent != etaj_cerut) state_next = doorclose;
              end
        doorclose: begin
                    if(door_cnt_val == 3 && etaj_curent>etaj_cerut)
                        state_next = movedown;
                    else if(door_cnt_val == 3 && (etaj_curent<etaj_cerut))
                        state_next = moveup;
                   end
        movedown: begin
                      if(etaj_curent == etaj_cerut)
                        state_next = dooropen;
                  end
        moveup: begin
                      if(etaj_curent == etaj_cerut)
                        state_next = dooropen;
                  end          
        dooropen: begin
                      if(door_cnt_val==3)
                        state_next = idle;
                  end         
        
	endcase
end      
    assign door_cnt_en = ((state == dooropen)||(state == doorclose));
    assign sus = (state==moveup)&&(etaj_cerut!=etaj_curent);
    assign jos = (state==movedown)&&(etaj_cerut!=etaj_curent);
    
endmodule
