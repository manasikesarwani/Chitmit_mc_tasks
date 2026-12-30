module counter (
    input reset,
    input enable,
    input clk,
    input updown,
    output reg [3:0] count
);
    always@(posedge clk)begin
        if(reset)
        count <= 0;
        else if(enable)begin
            if(updown)
                count <= count + 1;
            else
                count <= count - 1;
        end
    end
endmodule