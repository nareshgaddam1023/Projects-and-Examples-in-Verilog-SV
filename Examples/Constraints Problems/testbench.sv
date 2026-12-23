// Geting any of them in add,sum,mul,div

/*
class b;
  rand int unsigned A;
  typedef enum {ADD,SUB,MUL,DIV} op_t;
  rand op_t op;
  
  function void print_info();
    $display("A - %d ,OP - %p",A,op);
  endfunction
  
  constraint c1{
    (op inside {ADD,SUB});
  }
  
endclass

module tb;
  b b_h;
  
  initial begin
    b_h= new();
    for (int i=0;i<10;i++)begin
      b_h.randomize();
      b_h.print_info();
    end
  end
endmodule*/


// should not repeat same back to back

/*
class b;
  
  randc int unsigned a;
  int unsigned prev_a;
  bit had_previous;
  
  constraint c1{
    a < 5;
    a > 0;
  }
  
  constraint c2{
    (had_previous==1) -> (a != prev_a);
  }

  function void print_info();
    $display("A - %d",a);
  endfunction
    
  fun  ction void post_randomize();
    prev_a = a;
    had_previous=1;
  endfunction
  
endclass

module tb;
  b b_h;
  
  initial begin
    b_h=new();
    for (int i=0;i<15;i++)begin
      b_h.randomize();
      b_h.print_info();
    end
  end
endmodule*/


// dynamic arr with random number in asending order


/*class ab;
  
  rand int dyn_a[]; 
  
  constraint c2 {
    dyn_a.size() inside {[10:20]};
  }
  
  constraint c4{
    foreach(dyn_a[i]) {
      dyn_a[i] inside {[1:20]};
      dyn_a[i] <= dyn_a[i+1];
    }
  }
  
  function void print_info();
    $display("dyn_a - %p",dyn_a);
  endfunction
    
endclass

module tb;
  
  ab ab_h;
  
  initial begin
    ab_h=new();
    ab_h.randomize();
    ab_h.print_info();
  end
endmodule*/

// queue with random numbers in ascending order

/*
class ab;
  int dyn_q[$];
  rand int unsigned val;
  
  constraint c2 {
    val<100;
  }
  
  constraint c3 {
    unique {val};
  }
  
  function void print_info();
    $display("dyn_q - %p",dyn_q);
  endfunction
    
  function void post_randomize();
    dyn_q.push_back(val);
    dyn_q.sort();
  endfunction
  
endclass

module tb;
  
  ab ab_h;
  
  initial begin
    ab_h=new();
    for (int i=0;i<19;i++) begin
    ab_h.randomize();
    end
    ab_h.print_info();
  end
endmodule*/

// students with marks and theri avg

/*
class student_marks;
  
  rand int no_of_stud[];

  constraint total_no_students {
    no_of_stud.size() inside {[30:60]};
  }
  
  constraint avgerage {
    no_of_stud.sum() == 35 * no_of_stud.size();
  }
      
  constraint marks {
    foreach (no_of_stud[i]) {
      no_of_stud[i] inside {[0:100]};
    }
  }
      
  function void print_info();
    $display("no_of_students - %d",no_of_stud.size());
    $display("total students marks - %p", no_of_stud);
    $display("class average - %d ", no_of_stud.sum()/no_of_stud.size());
  endfunction
    
endclass

    
module tb;
  student_marks sm_h;
  
  initial begin
    sm_h=new();
    //sm_h.sum_of_student_marks.constraint_mode(0);
    sm_h.randomize();
    sm_h.print_info();
  end
  
endmodule*/

//dividing a class into 2 teams

/*
class total_class;
  
  rand int  no_of_students[];
  rand int  team_A[],team_B[];
  
  constraint sizeoftheclass {
    no_of_students.size()==30;
    team_A.size() == no_of_students.size()/2;
  }
  
  constraint c1 {
    team_A.size() == team_B.size();
  }
  
  constraint students{
    foreach (no_of_students[i]) no_of_students[i]==i+1;
  }
  
  constraint divide_teams {
    foreach (no_of_students[i]) {
      if (i < 15)
        team_A[i] == no_of_students[i];
      else
        team_B[i-15] == no_of_students[i];
    }
  }


  function automatic void print_info();
    $display("total_students-%d",no_of_students.size());
    $display("students - %p",no_of_students);
    $display("TEAM-A - %p",team_A);
    $display("TEAM-B - %p",team_B);
  endfunction
endclass

module tb;
  total_class tc_h;
  
  initial begin
    tc_h = new();
    tc_h.randomize();
    tc_h.print_info();
  end
  endmodule */


/*
class p1;
  rand shortint unsigned r1h,r2l,r2h,r3l;
  
  constraint c1 {
    r2h <= 98;
    r2l >= 2;
    r1h+1 == r2l;
    r2h+1 == r3l;
    r2l < r2h;
  }
endclass

module tb;
  p1 p_h;
  
  initial begin
    p_h=new();
    for (int i=0;i<5;i++) begin
      p_h.randomize();
      p_h.print_info();
    end
  end
  endmodule */


/*
class p1;
  
  rand int r_len[];  
  
  
  constraint c1{
    r_len.size() == 10;
  }
  
  constraint c2 {
    foreach(r_len[i]) r_len[i] inside {[0:1000]};
    r_len.sum()+ ((r_len.size()-1)*10) ==1000;
  }
  
  function void post_randomize();
    int unsigned addr_idx;
    for (int i = 0 ; i < r_len.size() ; i ++)
      begin
        $display("Region %0d, Start - %0d End - %0d ",i,addr_idx,addr_idx+r_len[i]-1);
        addr_idx = addr_idx+ r_len[i] + 10 ;
      end
  endfunction
  
endclass

module tb;
  p1 p_h;
  
  initial begin
    p_h=new();
    for (int i=0;i<5;i++) begin
      p_h.randomize();
      p_h.print_info();
    end
  end
  endmodule */

// randomizing 2 number and there should only be 2 bits differing between them

/*
class p1;
  rand bit [7:0] num1,num2;
  rand bit [2:0] indx1, indx2;
  
  constraint c1{
    idx1 != idx2; // Pick two different bit positions
    num2 == (num1 ^ (8'b1 << indx1) ^ (8'b1 << indx2));
  }
  
  function void print_info();
    $display("num1 - %b , num2 - %b, indx1-%d, idx2-%d",num1,num2,indx1,indx2);
  endfunction
  
endclass

module tb;
  p1 p_h;
  
  initial begin
    p_h=new();
    for (int i=0;i<5;i++) begin
      p_h.randomize();
      p_h.print_info();
    end
  end
  
endmodule */

// randomize one number and every time you randomize you should not change more than 2 bits

/*
class p1;
  rand bit [7:0] num1;
  bit [7:0] prev_num1;
  rand bit [2:0] indx1, indx2;
  
  constraint c1{
    num1 == (prev_num1 ^ (8'b1 << indx1) ^ (8'b1 << indx2)); 
  }
  
  constraint c2{
    indx1 != indx2;
  }
  
  function void post_randomize();
    prev_num1 = num1;
  endfunction
  
  function void print_info();
    $display("num1 - %b, indx1-%d, indx2-%d",num1,indx1,indx2);
  endfunction
  
endclass

module tb;
  p1 p_h;
  
  initial begin
    p_h=new();
    for (int i=0;i<5;i++) begin
      p_h.randomize();
      p_h.print_info();
    end
  end
  
endmodule */

// randomize two number and every time you randomize you should not change more than 2 bits

/*
class p1;
  rand bit [7:0] num1,num2;
  rand bit [7:0]mask;
  
  constraint c1{
    $countones(mask)==2;
  }
  
  constraint c2{
    num2==num1^mask;
  }
  
  function void print_info();
    $display("num1 - %b , num2 - %b",num1,num2);
  endfunction
  
endclass

module tb;
  p1 p_h;
  
  initial begin
    p_h=new();
    for (int i=0;i<5;i++) begin
      p_h.randomize();
      p_h.print_info();
    end
  end
  
endmodule */


// assigning phone numbers for general_purpose, govt_number, toll_free 

/*
class Phone_numbers;
  
  rand int phone_no;
  rand enum {General_purpose,Govt_Number,Toll_free} type_no;
  shortint govt_count,gen_count,toll_count;
  
  constraint limit_1{
    if (type_no == Toll_free)
      phone_no inside {[10010001:10019999]};
  }
  
  constraint limit_2{
     if (type_no == Govt_Number)
    phone_no inside {[20000001:20024999]};
  }
  
  constraint limit_3{
     if (type_no == General_purpose)
    phone_no inside {[90000001:90999999]};
  }
  
  constraint Weigthage_of_number_type{
    type_no dist {
      //Toll_free:=60,Govt_Number:=20,General_purpose:=20
      Toll_free:=60,General_purpose:=20,Govt_Number:=20
      //Toll_free:=60,Govt_Number:=20,General_purpose:=30
    };
  }
  
  function void total_count();
    if (type_no == Govt_Number)
      govt_count = govt_count+1;
    else if (type_no == General_purpose)
      gen_count = gen_count+1;
    else
      toll_count = toll_count+1;
  endfunction
  
  function void post_randomize();
    total_count();
  endfunction
  
  function void print_info();
    $display("phone_number-%d, type of number-%p",phone_no,type_no);
  endfunction
  
  function void print_count();
    $display("Govt_count-%d, Gen_count-%d, Toll_count-%d",govt_count,gen_count,toll_count);
  endfunction
  
endclass

module tb;
  Phone_numbers p_h;
  
  initial begin
    p_h=new();
    for (int i=0;i<50;i++) begin
      p_h.randomize();
      p_h.print_info();
    end
    p_h.print_count();
  end
  
endmodule */

// Fibonacci series

/*
class p1;
  rand int fs_a[];
  
  constraint c1{
    fs_a.size() inside {[10:20]};
  }
  
  constraint c2{
    foreach(fs_a[i]){
      if (i==0)
        fs_a[i]==0;
      else if (i==1)
        fs_a[i]==1;
      else
        fs_a[i]==(fs_a[i-1]+fs_a[i-2]);
    }
  }
      
  function void print_info();
    $display("Fibonacci series size -%d",fs_a.size);
    $display("Fibonacci series-%p",fs_a);
  endfunction
    
endclass
    
module tb;
  p1 p_h;
  
  initial begin
    p_h=new();
    //for (int i=0;i<5;i++) begin
      p_h.randomize();
      p_h.print_info();
    //end
  end
  
endmodule */

// 4x4 sudoko using 2d array

/*
class sudoko4x4;
  rand int sudorow1[],sudorow2[],sudorow3[],sudorow4[];
  
  constraint c1{
    this.sudorow1.size() == 4;
    this.sudorow2.size() == sudorow1.size();
    this.sudorow3.size() == sudorow1.size();
    this.sudorow4.size() == sudorow1.size();
  }
  
  constraint c2{
    foreach (sudorow1[i]) sudorow1[i] inside {[1:4]};
    foreach (sudorow2[i]) sudorow2[i] inside {[1:4]};
    foreach (sudorow3[i]) sudorow3[i] inside {[1:4]};
    foreach (sudorow4[i]) sudorow4[i] inside {[1:4]};
  }
  
  constraint unique_sudokovalue{
    unique{sudorow1};
    unique{sudorow2};
    unique{sudorow3};
    unique{sudorow4};
  }
  
  constraint sudoko_format_for_row1{
    foreach(sudorow1[i]) {
      sudorow1[i] != sudorow2[i];
      sudorow1[i] != sudorow3[i];
      sudorow1[i] != sudorow4[i];
    }
  }
      
  constraint sudoko_format_for_row2{
    foreach(sudorow2[i]) {
      sudorow2[i] != sudorow1[i];
      sudorow2[i] != sudorow3[i];
      sudorow2[i] != sudorow4[i];
    }
  }
      
  constraint sudoko_format_for_row3{
    foreach(sudorow3[i]) {
      sudorow3[i] != sudorow1[i];
      sudorow3[i] != sudorow2[i];
      sudorow3[i] != sudorow4[i];
    }
  }
      
  constraint sudoko_format_for_row4{
    foreach(sudorow4[i]) {
      sudorow4[i] != sudorow1[i];
      sudorow4[i] != sudorow2[i];
      sudorow4[i] != sudorow3[i];
    }
  }
  
  function void print_info();
  	$display("---------------4x4Sudoku-----------------");
    $display("row1 - %p",sudorow1);
    $display("row2 - %p",sudorow2);
    $display("row3 - %p",sudorow3);
    $display("row4 - %p",sudorow4);
  endfunction

endclass

module tb;
  sudoko4x4 p_h;
  
  initial begin
    p_h=new();
    //for (int i=0;i<5;i++) begin
      p_h.randomize();
      p_h.print_info();
    //end
  end
  
endmodule */

// 9x9 sudoko using 2d array


class sudoko9x9;
  rand int sudorow1[],sudorow2[],sudorow3[],sudorow4[],sudorow5[],sudorow6[],sudorow7[],sudorow8[],sudorow9[];
  
  constraint c1{
    this.sudorow1.size() == 9;
    this.sudorow2.size() == sudorow1.size();
    this.sudorow3.size() == sudorow1.size();
    this.sudorow4.size() == sudorow1.size();
    this.sudorow5.size() == sudorow1.size();
    this.sudorow6.size() == sudorow1.size();
    this.sudorow7.size() == sudorow1.size();
    this.sudorow8.size() == sudorow1.size();
    this.sudorow9.size() == sudorow1.size();
  }
  
  constraint c2{
    foreach (sudorow1[i]) sudorow1[i] inside {[1:9]};
    foreach (sudorow2[i]) sudorow2[i] inside {[1:9]};
    foreach (sudorow3[i]) sudorow3[i] inside {[1:9]};
    foreach (sudorow4[i]) sudorow4[i] inside {[1:9]};
    foreach (sudorow5[i]) sudorow5[i] inside {[1:9]};
    foreach (sudorow6[i]) sudorow6[i] inside {[1:9]};
    foreach (sudorow7[i]) sudorow7[i] inside {[1:9]};
    foreach (sudorow8[i]) sudorow8[i] inside {[1:9]};
    foreach (sudorow9[i]) sudorow9[i] inside {[1:9]};
  }
  
  constraint unique_sudokovalue{
    unique{sudorow1};
    unique{sudorow2};
    unique{sudorow3};
    unique{sudorow4};
    unique{sudorow5};
    unique{sudorow6};
    unique{sudorow7};
    unique{sudorow8};
    unique{sudorow9};
  }
  
  constraint sudoko_format_for_row1{
    foreach(sudorow1[i]) {
      sudorow1[i] != sudorow2[i];
      sudorow1[i] != sudorow3[i];
      sudorow1[i] != sudorow4[i];
      sudorow1[i] != sudorow5[i];
      sudorow1[i] != sudorow6[i];
      sudorow1[i] != sudorow7[i];
      sudorow1[i] != sudorow8[i];
      sudorow1[i] != sudorow9[i];
    }
  }
      
  constraint sudoko_format_for_row2{
    foreach(sudorow2[i]) {
      sudorow2[i] != sudorow1[i];
      sudorow2[i] != sudorow3[i];
      sudorow2[i] != sudorow4[i];
      sudorow2[i] != sudorow4[i];
      sudorow2[i] != sudorow5[i];
      sudorow2[i] != sudorow6[i];
      sudorow2[i] != sudorow7[i];
      sudorow2[i] != sudorow8[i];
      sudorow2[i] != sudorow9[i];
    }
  }
      
  constraint sudoko_format_for_row3{
    foreach(sudorow3[i]) {
      sudorow3[i] != sudorow1[i];
      sudorow3[i] != sudorow2[i];
      sudorow3[i] != sudorow4[i];
      sudorow3[i] != sudorow5[i];
      sudorow3[i] != sudorow6[i];
      sudorow3[i] != sudorow7[i];
      sudorow3[i] != sudorow8[i];
      sudorow3[i] != sudorow9[i];
    }
  }
      
  constraint sudoko_format_for_row4{
    foreach(sudorow4[i]) {
      sudorow4[i] != sudorow1[i];
      sudorow4[i] != sudorow2[i];
      sudorow4[i] != sudorow3[i];
      sudorow4[i] != sudorow5[i];
      sudorow4[i] != sudorow6[i];
      sudorow4[i] != sudorow7[i];
      sudorow4[i] != sudorow8[i];
      sudorow4[i] != sudorow9[i];
    }
  }
  
  constraint sudoko_format_for_row5{
    foreach(sudorow5[i]) {
      sudorow5[i] != sudorow1[i];
      sudorow5[i] != sudorow2[i];
      sudorow5[i] != sudorow3[i];
      sudorow5[i] != sudorow4[i];
      sudorow5[i] != sudorow6[i];
      sudorow5[i] != sudorow7[i];
      sudorow5[i] != sudorow8[i];
      sudorow5[i] != sudorow9[i];
    }
  }
      
  constraint sudoko_format_for_row6{
    foreach(sudorow6[i]) {
      sudorow6[i] != sudorow1[i];
      sudorow6[i] != sudorow2[i];
      sudorow6[i] != sudorow3[i];
      sudorow6[i] != sudorow4[i];
      sudorow6[i] != sudorow5[i];
      sudorow6[i] != sudorow7[i];
      sudorow6[i] != sudorow8[i];
      sudorow6[i] != sudorow9[i];
    }
  }
      
  constraint sudoko_format_for_row7{
    foreach(sudorow7[i]) {
      sudorow7[i] != sudorow1[i];
      sudorow7[i] != sudorow2[i];
      sudorow7[i] != sudorow3[i];
      sudorow7[i] != sudorow4[i];
      sudorow7[i] != sudorow5[i];
      sudorow7[i] != sudorow6[i];
      sudorow7[i] != sudorow8[i];
      sudorow7[i] != sudorow9[i];
    }
  }
      
  constraint sudoko_format_for_row8{
    foreach(sudorow8[i]) {
      sudorow8[i] != sudorow1[i];
      sudorow8[i] != sudorow2[i];
      sudorow8[i] != sudorow3[i];
      sudorow8[i] != sudorow4[i];
      sudorow8[i] != sudorow5[i];
      sudorow8[i] != sudorow6[i];
      sudorow8[i] != sudorow7[i];
      sudorow8[i] != sudorow9[i];
    }
  }
  
  constraint sudoko_format_for_row9{
    foreach(sudorow9[i]) {
      sudorow9[i] != sudorow1[i];
      sudorow9[i] != sudorow2[i];
      sudorow9[i] != sudorow3[i];
      sudorow9[i] != sudorow4[i];
      sudorow9[i] != sudorow5[i];
      sudorow9[i] != sudorow6[i];
      sudorow9[i] != sudorow7[i];
      sudorow9[i] != sudorow8[i];
    }
  }
      
  function void print_info();
    $display("-----------------9x9Sudoku-------------------");
    $display("row1 - %p",sudorow1);
    $display("row2 - %p",sudorow2);
    $display("row3 - %p",sudorow3);
    $display("row4 - %p",sudorow4);
    $display("row5 - %p",sudorow5);
    $display("row6 - %p",sudorow6);
    $display("row7 - %p",sudorow7);
    $display("row8 - %p",sudorow8);
    $display("row9 - %p",sudorow9);
  endfunction

endclass

module tb;
  sudoko9x9 p_h;
  
  initial begin
    p_h=new();
    //for (int i=0;i<5;i++) begin
      p_h.randomize();
      p_h.print_info();
    //end
  end
  
endmodule

/*
class sudoko2;
  rand int sudo_arr[4][4];
  
  constraint c1{
    foreach (sudo_arr[i, j]) {
      sudo_arr[i][j] inside {[1:4]};
  }
  }
  
constraint unique_rows_c {
    foreach (sudo_arr[i]) {
      unique { sudo_arr[0][i], sudo_arr[1][i], sudo_arr[2][i], sudo_arr[3][i]};
    }
  }
  
  function void print_info();
    $display("sudoko - %p",sudo_arr);
  endfunction
  
endclass

module tb;
  sudoko2 p_h;
  
  initial begin
    p_h=new();
    //for (int i=0;i<5;i++) begin
      p_h.randomize();
      p_h.print_info();
    //end
  end
  
endmodule */
