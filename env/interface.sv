interface uart_interface(input logic clk); 
    logic rst_n; 
    logic [7:0] data_in; 
    logic [7:0] data_out; 
    logic tx_start; 
    logic tx_done; 
    logic rx_done; 
endinterface