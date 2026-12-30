`timescale 1ns/1ps
module counter_tb;
reg reset;
reg enable;
reg clk;
reg updown;
wire [3:0] count;

counter dut(
    .reset(reset),
    .enable(enable),
    .clk(clk),
    .updown(updown),
    .count(count)
);

always #10 clk = ~clk;

initial begin
    $monitor("count = %d, reset = %b, enable = %b, updown = %b", count, reset, enable, updown);
    clk = 0;
    reset = 1;
    enable = 0;
    updown = 1;
    #20 reset = 0;
        enable = 1;
        updown = 0;
    #300 updown = 1;
    #300 $finish;
end
endmodule