  //replication opreator - 2{} (the number decides how many times it should repeat)
  // {2{1'b1}}=11
  // concatination operator - if ais 2bit and bis 1bit var={a,b}- 3bit

module tb;
  reg clk,rst;
  reg [6:0] temp;
  wire [6:0] thermostatreading;
  wire cool, heat;

  always #5 clk = ~clk;

  automaticTemp dut (clk,rst,temp,thermostatreading,cool,heat);

  initial begin
    clk = 0;
    rst = 1;
    temp = 0;
    #10;
    rst = 0;
    temp = 9;
    repeat (1000) @(posedge clk);
    $finish;
  end
  
  initial begin
    $dumpfile("dump.vcd"); $dumpvars;
  end

endmodule
