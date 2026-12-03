module rx_top(input clk, input rst, input rx, input rdy_cr, output rdy, output [7:0] data_out);

wire tx_enb;
wire rx_enb;

uart_baud_gen baud_inst(
.clk(clk),
.reset(rst),
.tx_enb(tx_enb),
.rx_enb(rx_enb)
);

uart_rx rx_inst(
.clk(clk),
.rst(rst),
.rx(rx),
.rdy_cr(~rdy_cr),
.clk_en(rx_enb),
.rdy(rdy),
.data_out(data_out)
);

endmodule
                 