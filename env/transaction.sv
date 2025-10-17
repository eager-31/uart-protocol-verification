class uart_transaction;
  rand bit [7:0] data;
  
  function void display(string tag);
    $display("[%0s] Data = %0h", tag, data);
  endfunction
endclass