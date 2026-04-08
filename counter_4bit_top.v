module counter_4bit_top(
    input clk,
    input rst,
    output [3:0] count
);
wire one_sec_clk;
counter_4bit counter(
    .clk(one_sec_clk),
    .rst(rst),
    .count(count)
);
one_sec_divider divider(
    .clk(clk),
    .rst(rst),
    .one_sec_clk(one_sec_clk)
);
endmodule