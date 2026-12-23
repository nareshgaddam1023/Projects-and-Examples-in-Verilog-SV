// gate-level model
// 3-bit comarator
module comparator_3bit(input[2:0]A,input[2:0]B,output A_greater,A_equal,A_less);
  
  wire A2bar,A1bar,A0bar,B2bar,B1bar,B0bar;
  wire a2_b2,a1_b1,a0_b0;
  wire w1,w2,w3,w4,w5,w6;
  
  // complement of every input bit
  not a2bar(A2bar,A[2]);
  not a1bar(A1bar,A[1]);
  not a0bar(A0bar,A[0]);
  not b2bar(B2bar,B[2]);
  not b1bar(B1bar,B[1]);
  not b0bar(B0bar,B[0]);
  
  // a_equal
  xnor MSB(a2_b2,A[2],B[2]);
  xnor (a1_b1,A[1],B[1]);
  xnor LSB(a0_b0,A[0],B[0]);
  and a_equal (A_equal,a2_b2,a1_b1,a0_b0);
  
  // a_greater
  and (w1,A[2],B2bar);
  and (w2,a2_b2,A[1],B1bar);
  and (w3,a2_b2,a1_b1,A[0],B0bar);
  or a_greater (A_greater,w1,w2,w3);
  
  // a_less
  and (w4,A2bar,B[2]);
  and (w5,a2_b2,A1bar,B[1]);
  and (w6,a2_b2,a1_b1,A0bar,B[0]);
  or a_less (A_less,w4,w5,w6);
  
endmodule
