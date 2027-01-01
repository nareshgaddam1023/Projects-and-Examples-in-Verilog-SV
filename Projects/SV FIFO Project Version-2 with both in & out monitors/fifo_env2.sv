// ---------------- Environment ----------------
  class fifo_env;
    mailbox #(fifo_txn) gen2drv = new();
    mailbox #(fifo_txn) inm2scb = new();
    mailbox #(fifo_txn) outm2scb = new();

    fifo_generator  gen;
    fifo_driver     drv;
    fifo_in_monitor in_mon;
    fifo_out_monitor out_mon;
    fifo_scoreboard scb;

    function new(virtual fifo_if.DRV drv_vif,
                 virtual fifo_if.MON mon_vif,
                 int unsigned n_txns);
      gen = new(gen2drv, n_txns);
      drv = new(drv_vif, gen2drv);
      in_mon = new(mon_vif,inm2scb);
      out_mon = new(mon_vif,outm2scb);
      scb = new(inm2scb,outm2scb);
    endfunction

    task run();
      fork
        gen.run();
        drv.run();
        in_mon.run();
        out_mon.run();
        scb.run_in();
        scb.run_out();
      join_none

      wait (gen.done.triggered);
      while (gen2drv.num() != 0) @(in_mon.vif.mon_cb);
      repeat (5) @(in_mon.vif.mon_cb);                 

      scb.report();
    endtask
  endclass