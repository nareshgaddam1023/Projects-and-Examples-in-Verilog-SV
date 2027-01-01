class fifo_out_monitor;
  virtual fifo_if.MON vif;
  mailbox #(fifo_txn) outm2scb;
  bit rd_pending;
  
  function new(virtual fifo_if.MON vif,mailbox #(fifo_txn) outm2scb);
    this.vif = vif;
    this.outm2scb = outm2scb;
  endfunction
  
  task run();
    fifo_txn tr;
    
    forever begin
      @(vif.mon_cb);
      if (rd_pending) begin
        tr = new();
        tr.op = READ;
        tr.data = vif.mon_cb.rd_data;
        $display("from output monitor  %p - %t",tr.convert2string(),$time);
        outm2scb.put(tr);
        rd_pending=0;	
      end
      rd_pending = vif.mon_cb.rd_en && !vif.mon_cb.empty;
    end
  endtask
endclass