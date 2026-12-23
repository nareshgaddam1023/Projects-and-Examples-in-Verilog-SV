// behavioural model
// non-overlapping 100 sequence detection
module seq_detector_mealy(input clk,rst,input din,output reg detected);
  
  reg [1:0] Current_state,next_state;
  
  parameter S0=2'b00;
  parameter S1=2'b01;
  parameter S2=2'b10;
  
  // state register
  always @(posedge clk,rst)
    begin
      if (rst)
        Current_state<=S0;
      else 
        Current_state<=next_state;
    end
  
  // next_state register
  always@(*) begin
    
    next_state=Current_state;
    
    case(Current_state)
      
      S0: begin
        if (din)
          next_state=S1;
        else 
          next_state=S0;
      end
      
      S1: begin
        if (!din)
          next_state=S2;
        else 
          next_state=S1;
      end
      
      S2: begin
        if (!din)
          next_state=S0;
        else
          next_state=S1;
      end
    endcase
  end
  
  // output logic
  always@(*)
    begin
      if (Current_state==S2&&din==0)
        detected=1;
      else 
        detected=0;
    end
endmodule
