// Code your design here
module second_biggest(input [7:0]A,input [7:0]B,input [7:0]C,output [7:0] second_max);
  
  assign second_max= (((A>=B)&&(A<=C))||((A<=B)&&(A>=C)))?A:
    (((B>=A)&&(B<=C))||((B<=A)&&(B>=C)))?B:C;
  
endmodule
