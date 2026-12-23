// behavioural model
// odd states up&down counter
module odd_updown_counter(input clk,rst,up_down,output [2:0]count);
  
  reg [2:0] count_r,count_nxt;
  
  assign count=count_r;
  
  always@(*) begin
    count_nxt=count_r;
    // up_down=1 (up counting)
    if (up_down) begin
      if(count_r==7)
        count_nxt=1;
      else
        count_nxt=count_r+2;
    end
    // up_down=0 (down counting)
    else begin
      if(count_r==1)
        count_nxt=7;
      else
        count_nxt=count_r-2;
    end
  end
    
  always @(posedge clk or posedge rst)
      begin
        if (rst)
          count_r<=1;
        else
          count_r<=count_nxt;
      end
    
endmodule
