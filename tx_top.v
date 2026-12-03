module tx_top(input clk, input rst, input wr_enb, input [7:0] data_in, output tx, output busy);

wire tx_enb;
wire rx_enb;

uart_baud_gen baud_inst(
.clk(clk),
.reset(rst),
.tx_enb(tx_enb),
.rx_enb(rx_enb)
);

uart_tx tx_inst(
.clk(clk),
.rst(rst),
.wr_enb(~wr_enb),
.enb(tx_enb),
.data_in(data_in),
.tx(tx),
.busy(busy)
);

endmodule
