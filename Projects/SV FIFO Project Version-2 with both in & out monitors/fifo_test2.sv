`include "fifo_intf2.sv"

package fifo_pkg2;
`include "fifo_txn2.sv"
`include "fifo_gen2.sv"
`include "fifo_drv2.sv"
`include "fifo_inmonitor2.sv"
`include "fifo_outmonitor2.sv"
`include "fifo_scrb2.sv"
`include "fifo_env2.sv"
endpackage

import fifo_pkg2::*;

class fifo_test;
  fifo_env env;
  
  function new(virtual fifo_if.DRV drv_vif,virtual fifo_if.MON mon_vif,int unsigned n_txns = 200);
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