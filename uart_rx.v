module uart_rx(input clk, input rst, input rx, input rdy_cr, input clk_en, output reg rdy, output reg [7:0] data_out);

parameter start_state    = 2'b00;
parameter data_out_state = 2'b01;
parameter stop_state     = 2'b10;

reg [1:0] state = start_state;
reg [3:0] sample = 4'd0;
reg [3:0] index = 4'd0;
reg [7:0] temp_register = 8'd0;
reg rx_sync1, rx_sync2;

always @(posedge clk or negedge rst)
begin
if (~rst)
begin
rx_sync1 <= 1'b1;
rx_sync2 <= 1'b1;
end
else
begin
rx_sync1 <= rx;
rx_sync2 <= rx_sync1;
end
end

always @(posedge clk or negedge rst)
begin
if (~rst)
begin
rdy <= 1'b0;
data_out <= 8'd0;
state <= start_state;
sample <= 4'd0;
index <= 4'd0;
temp_register <= 8'd0;
end

else
begin
if (rdy_cr)
rdy <= 1'b0;
if (clk_en)
begin
case(state)

start_state:
begin
if (rx_sync2 == 1'b0)
sample <= sample + 1'b1;
else
sample <= 4'd0;
if (sample == 4'd15)
begin
state <= data_out_state;
sample <= 4'd0;
index <= 4'd0;
temp_register <= 8'd0;
end
end

data_out_state:
begin
if (sample == 4'd15)
sample <= 4'd0;
else
sample <= sample + 1'b1;
if (sample == 4'd8)
temp_register[index[2:0]] <= rx_sync2;
if (sample == 4'd15)
begin
index <= index + 1'b1;
if (index == 4'd7)
state <= stop_state;
end
end

stop_state:
begin
if (sample == 4'd15)
sample <= 4'd0;
else
sample <= sample + 1'b1;
if (sample == 4'd15)
begin
if (rx_sync2 == 1'b1)
begin
data_out <= temp_register;
rdy <= 1'b1;
end
state <= start_state;
sample <= 4'd0;
index <= 4'd0;
end
end

default:
begin
state <= start_state;
end
endcase

end
end
end
endmodule