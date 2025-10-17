class scoreboard;
  uart_transaction tr_a,tr_e;
  mailbox mbxms;
  mailbox mbxds;
  
  function new(mailbox mbxms,mailbox mbxds);
    this.mbxms = mbxms;
    this.mbxds = mbxds;
  endfunction
  
  task run();
    forever begin
      mbxms.get(tr_e);
      mbxds.get(tr_a);
      
      if(tr_e.data == tr_a.data)
        $display("Pass sent data =%h | recived data =%h",tr_a.data,tr_e.data);
      else
        $display("FAIL sent data =%h | recived data =%h",tr_a.data,tr_e.data);
    end
  endtask
endclass