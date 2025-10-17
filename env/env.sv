class env;
  virtual uart_interface vif;
  generator gen;
  driver drv;
  monitor mon;
  scoreboard soc;
  mailbox mbxgd;
  mailbox mbxms;
  mailbox mbxds;
  
  function new(virtual uart_interface vif);
    this.vif= vif;
  endfunction
  task build();
    mbxgd = new();
    mbxms = new();
    mbxds = new();
    gen = new(mbxgd);
    drv = new(vif,mbxgd,mbxds);
    mon = new(vif,mbxms);
    soc = new(mbxms,mbxds);
  endtask
  task run();
    build();
    fork
      gen.run();
      drv.run();
      mon.run();
      soc.run();
    join_none
  endtask
endclass
  