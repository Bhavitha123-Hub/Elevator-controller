module elevator_controller(
    input clk,
    input reset,
    input [1:0] request,
    output reg [1:0] current_floor,
    output reg direction
);

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        current_floor <= 2'b00;
        direction <= 0;
    end
    else
    begin
        if(request > current_floor)
        begin
            current_floor <= current_floor + 1;
            direction <= 1;
        end
        else if(request < current_floor)
        begin
            current_floor <= current_floor - 1;
            direction <= 0;
        end
        else
        begin
            current_floor <= current_floor;
        end
    end
end

endmodule