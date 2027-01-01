`timescale 1ns/1ps
`include "fifo_test2.sv"

module tb_top2;
  import fifo_pkg2::*;
  logic clk = 0;
  logic rst_n;
  always #5 clk = ~clk;
  
  fifo_if tb_pif (.clk(clk), .rst_n(rst_n));
  
  fifo_dut dut (.vif(tb_pif.DUT));
  
  initial begin
    rst_n = 0;
    repeat (2) @(posedge clk);
    rst_n = 1;
  end
  
  initial begin
    fifo_test t;
    wait (rst_n);
    // Class handles take modport-typed virtual interfaces
    t = new(tb_pif,tb_pif, 20);
    t.run();
    $finish;
  end
  
  initial begin
    #1000;
    $fatal(1, "Simulation timeout");
  end
  
  initial begin
    $dumpfile("dump.vcd"); $dumpvars;
  end
endmodule