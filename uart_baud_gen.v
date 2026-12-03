module uart_baud_gen(input clk, input reset, output tx_enb, output rx_enb);

reg [12:0]tx_counter;
reg [8:0]rx_counter;

always @(posedge clk or negedge reset)
begin
if(!reset)
tx_counter <= 0;
else if(tx_counter == 5207)
tx_counter <= 0;
else
tx_counter <= tx_counter + 1'b1;
end

always @(posedge clk or negedge reset)
begin
if(!reset)
rx_counter <= 0;
else if(rx_counter == 324)
rx_counter <= 0;
else
rx_counter <= rx_counter + 1'b1;
end

assign tx_enb = (tx_counter == 5207);
assign rx_enb = (rx_counter == 324);

endmodule
