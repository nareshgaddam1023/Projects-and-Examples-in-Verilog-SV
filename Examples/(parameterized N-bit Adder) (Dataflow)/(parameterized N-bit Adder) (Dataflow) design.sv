// dataflow model
// n-bit parallel adder
module parameterized_adder #(parameter N=4) (input [N-1:0]A,input [N-1:0]B,input cin,output [N-1:0]sum,output cout);
  
  assign {cout,sum}=A+B+cin;
  
endmodule
