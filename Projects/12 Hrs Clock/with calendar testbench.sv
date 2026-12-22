module tb;
  wire [5:0] sec,min;
  reg mode=0,set=0,inc=0,dec=0;
  wire [3:0] hrs12;
  wire am_pm;
  wire [4:0] day;
  wire [3:0] month;
  wire [10:0] year;
  reg clk=0,rst;

  always #5 clk = ~clk;

  digitalclock12hwithcalender dut (clk,rst,inc,dec,mode,set,sec,min,hrs12,am_pm,day,month,year);

  initial begin
    rst = 1;@(posedge clk) rst = 0;
    mode=1; // mode button pressed 1st time
    // hours setting 
    inc=1; 
    dec=0;  // increment hours 12 to 01
    @(posedge clk)
    mode=0; // mode button relesed
    inc=0;
    @(posedge clk)
    mode=1; // mode button pressed 2nd time
    // minutes setting
    dec=1; // decrement minutes 00 to 59
    @(posedge clk)
    mode=0;
    dec=0;
    @(posedge clk)
    mode=1;// mode button pressed 3rd time
    @(posedge clk)
    mode=0;
    @(posedge clk)
    mode=1; // mode button pressed 4th time
    @(posedge clk)
    mode=0;
    @(posedge clk)
    mode=1; // mode button pressed 5th time
    inc=1;
    @(posedge clk)
    mode=0;
    @(posedge clk)
    mode=1;// mode button pressed 6th time
    inc=1;
    @(posedge clk)
    mode=0;
    inc=0;
    @(posedge clk)
    mode=1;// mode button pressed 7th time
    inc=1;
    @(posedge clk)
    mode=0;
    inc=0;
    @(posedge clk)
    set=1;
  end
  
  always @(posedge clk) begin
    if (hrs12==12&&min==10&&sec==10)
      $display("TIME = %02d:%02d:%02d AM | date:month:year= %02d:%02d:%4d",
                  hrs12,min,sec,day,month,year);
      else
        $display("TIME = %02d:%02d:%02d PM | date:month:year= %02d:%02d:%4d",
                  hrs12,min,sec,day,month,year);
  end

  initial begin
    repeat(30) @(posedge clk);
    $finish;
  end
 
  initial begin
    $dumpfile("dump.vcd"); $dumpvars;
  end
  
endmodule
