class fifo_in_monitor;
  virtual fifo_if.MON vif;
  mailbox #(fifo_txn) inm2scb;
  
  function new(virtual fifo_if.MON vif, mailbox #(fifo_txn) inm2scb);
    this.vif     = vif;
    this.inm2scb = inm2scb;
  endfunction
  
  task run();
    fifo_txn tr;
    forever begin
      @(vif.mon_cb);
      if (vif.mon_cb.wr_en && !vif.mon_cb.full) begin
        tr = new();
        tr.op   = WRITE;
        tr.data = vif.mon_cb.wr_data;
        $display("from input monitor  %p",tr.convert2string());
        inm2scb.put(tr);
      end
    end
  endtask
endclass