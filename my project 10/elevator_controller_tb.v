`timescale 1ns/1ps

module elevator_controller_tb;

reg clk;
reg reset;
reg [1:0] request;

wire [1:0] current_floor;
wire direction;

elevator_controller uut(
    .clk(clk),
    .reset(reset),
    .request(request),
    .current_floor(current_floor),
    .direction(direction)
);

always #5 clk = ~clk;

initial
begin

clk = 0;
reset = 1;
request = 0;

#10;

reset = 0;

request = 2'b11;

#40;

request = 2'b01;

#40;

request = 2'b10;

#30;

$finish;

end

initial
begin
$monitor("Time=%0t Request=%d Current Floor=%d Direction=%d",
$time,request,current_floor,direction);
end

endmodule