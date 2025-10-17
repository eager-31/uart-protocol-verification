class generator;
  uart_transaction tr;
  mailbox mbxgd;
  function new(mailbox mbxgd);
    this.mbxgd = mbxgd;
  endfunction
  
  task run();
    repeat(2)begin
      tr=new();
      tr.randomize();
      tr.display("GEN");
      mbxgd.put(tr);
    end
    #1;
  endtask
  endclass