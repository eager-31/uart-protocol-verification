class monitor;
  virtual uart_interface vif;
  uart_transaction tr;
  mailbox mbxms;
  
  function new(virtual uart_interface vif,mailbox mbxms);
    this.vif= vif;
    this.mbxms = mbxms;
  endfunction
  
 task run();
  forever begin
    @(posedge vif.rx_done);
    @(posedge vif.clk);  
    tr = new();
    tr.data = vif.data_out;
    tr.display("MON");
    mbxms.put(tr);
  end
endtask
endclass
