// dataflow model
// finding second biggest number in three numbers
module switch_level_gates ( input A, B, C, output y_and,y_nand,y_xor,y_xnor);

  supply1 vdd;
  supply0 gnd;

  // 3-input NAND Gate
  wire n1, n2;

  pmos p0 (y_nand, vdd, A);
  pmos p1 (y_nand, vdd, B);
  pmos p2 (y_nand, vdd, C);

  nmos ntop1    (y_nand, n1, A);
  nmos nbottom1 (n1, n2, B);
  nmos nbottom2 (n2, gnd, C);

  // 3-input AND Gate
  wire n3, n4, out1;

  pmos p3 (out1, vdd, A);
  pmos p4 (out1, vdd, B);
  pmos p5 (out1, vdd, C);

  nmos ntop2    (out1, n3, A);
  nmos nbottom3 (n3, n4, B);
  nmos nbottom4 (n4, gnd, C);

  // Inverter
  pmos p_inv (y_and, vdd, out1);
  nmos n_inv (y_and, gnd, out1);
  
  wire Abar,Bbar,Cbar;
  wire out2,out3,out4;
  // 3-input Xnor Gate
  
  // A-inverter=Abar
  pmos Ainvp(Abar,vdd,A);
  nmos Ainvn(Abar,gnd,A);
  // B-inverter=Bbar
  pmos Binvp(Bbar,vdd,B);
  nmos Binvn(Bbar,gnd,B);
  // C-inverter=Cbar
  pmos Cinvp(Cbar,vdd,C);
  nmos Cinvn(Cbar,gnd,C);
  
  // pmos stage-1
  pmos p6(out2,vdd,Abar);
  pmos p7(out2,vdd,B);
  pmos p8(out2,vdd,Cbar);
  // pmos stage-2
  pmos p9(out3,out2,A);
  pmos p10(out3,out2,Bbar);
  pmos p11(out3,out2,Cbar);
  // pmos stage-3
  pmos p12(out4,out3,Abar);
  pmos p13(out4,out3,Bbar);
  pmos p14(out4,out3,C);
  // pmos stage-4
  pmos p15(y_xnor,out4,A);
  pmos p16(y_xnor,out4,B);
  pmos p17(y_xnor,out4,C);
  
  wire w1,w2,w3,w4,w5,w6,w7,w8;
  //nmos stage-1
  nmos top1(y_xnor,w1,Abar);
  nmos mid1(w1,w2,B);
  nmos bottom1(w2,gnd,Cbar);
  //nmos stage-2
  nmos top2(y_xnor,w3,A);
  nmos mid2(w3,w4,Bbar);
  nmos bottom2(w4,gnd,Cbar);
  //nmos stage-3
  nmos top3(y_xnor,w5,Abar);
  nmos mid3(w5,w6,Bbar);
  nmos bottom3(w6,gnd,C);
  //nmos stage-4
  nmos top4(y_xnor,w7,A);
  nmos mid4(w7,w8,B);
  nmos bottom4(w8,gnd,C);
  
  // 3-input xor gate
  pmos invxorp(y_xor,vdd,y_xnor);
  nmos invxorn(y_xor,gnd,y_xnor);
  
endmodule
