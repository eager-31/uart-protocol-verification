`include "interface.sv"
`include "package.sv"
module top;
  import uart_pkg::*;
  logic clk;
  uart_interface intf(clk);
  uart_top dut(.clk(clk),.rst_n(intf.rst_n),.data_in(intf.data_in),.tx_start(intf.tx_start),.data_out(intf.data_out),.tx_done(intf.tx_done),.rx_done(intf.rx_done));
  env envv;
  
  initial begin
    clk=0;
    forever #5 clk=~clk;
  end
  
  initial begin
    intf.rst_n=0;
    #5 intf.rst_n=1;
    envv = new(intf);
    envv.run();
  end
  initial begin
    $dumpfile("uart.vcd");
    $dumpvars(0,top);
    #1000;
    $finish;
  end
endmodule