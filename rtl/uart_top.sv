module uart_top(
input logic clk,
input logic rst_n,
input  logic [7:0] data_in,
input  logic       tx_start,
output logic [7:0] data_out,
output logic       tx_done,
output logic       rx_done
);
  
  logic tx_line;
  
  uart_tx uart_tx_inst(.clk(clk),.rst_n(rst_n),.tx_line(tx_line),.data_in(data_in),.tx_start(tx_start),.tx_done(tx_done));
 
  uart_rx uart_rx_inst(.clk(clk),.rst_n(rst_n),.rx_line(tx_line),.data_out(data_out),.rx_done(rx_done));
  
endmodule