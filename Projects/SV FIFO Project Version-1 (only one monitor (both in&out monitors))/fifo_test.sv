`timescale 1ns/1ps

`include "fifo_intf.sv"

package fifo_pkg;
`include "fifo_txn.sv"
`include "fifo_gen.sv"
`include "fifo_drv.sv"
`include "fifo_monitor.sv"
`include "fifo_scrb.sv"
`include "fifo_env.sv"
endpackage

import fifo_pkg::*;

// ---------------- Test ----------------
  class fifo_test;
    fifo_env env;

    function new(virtual fifo_if.DRV drv_vif,
                 virtual fifo_if.MON mon_vif,
                 int unsigned n_txns = 200);
      env = new(drv_vif, mon_vif, n_txns);
    endfunction

    task run();
      env.run();
      if (env.scb.n_fail == 0 && env.scb.n_pass > 0)
        $display("*** TEST PASSED ***");
      else
        $display("*** TEST FAILED ***");
    endtask
  endclass
