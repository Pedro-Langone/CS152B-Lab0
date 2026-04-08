`timescale 1ns / 1ps
module one_sec_divider(
    input wire clk,
    input wire rst,
    output reg one_sec_clk 
    );
reg [26:0] count;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        count <= 0;
        one_sec_clk <= 0;
    end else if (count == 499_999_99) begin
        count <= 0;
        one_sec_clk <= ~one_sec_clk; // Toggle the output clock every second
    end else begin
        count <= count + 1;
    end
end
endmodule
