module digitalclock12hwithcalender(input clk,rst,inc,dec,mode,set,output[5:0]sec,min,output[3:0]hrs12,output am_pm,output [4:0]day,output [3:0]month,output[10:0]year);
  
  reg [5:0] sec_r,sec_nxt,min_r,min_nxt;
  reg [3:0] hrs_r12,hrs_nxt12;
  reg am_pm_r,am_pm_nxt;
  reg [2:0] state;
  reg run;  
  reg [4:0] day_r,day_nxt,days_in_month,days_in_month_prev;
  reg [3:0] month_r,month_nxt;
  reg [10:0] year_r,year_nxt;
  
  
 assign sec= sec_r;
 assign min= min_r;
 assign hrs12=hrs_r12;
 assign am_pm=am_pm_r;
 assign month=month_r;
 assign day=day_r;
 assign year=year_r;
  
  always@(posedge clk or posedge rst)
    begin
      if (rst)
        state<=0;
    
      else if (mode) begin
        if (state == 7)
          state <= 0;
        else
          state <= state + 1;
        end
      
      else if (!mode) begin
        state<=state;
      end
    end
  
  // state=1 ---> hours should change
  // state=2 ---> minutes should change
  // state=3 ---> seconds should change
  // state=4 ---> AM_PM should change
  // state=5 ---> day should change
  // state=6 ---> month should change
  // state=7 ---> year should change
  // state=0 ---> reset
  
  always@(posedge clk or posedge rst) begin
    if (rst)
      run<=0;
    else if (set)
      run<=1;
  end
  
  // hours block
  always@(*)
    begin
      hrs_nxt12 = hrs_r12;
      // hours setting
      if (state==1 && !run) begin
        // incrementing hour
        if (inc && !dec) begin
          if (hrs_r12 == 12)
            hrs_nxt12 = 1;
          else
            hrs_nxt12 = hrs_r12 + 1;
        end
        // decrementing hour
        else if (dec && !inc) begin
          if (hrs_r12 == 1)
            hrs_nxt12 = 12;
          else
            hrs_nxt12 = hrs_r12 - 1;
        end
        else if (dec && inc || !dec && !inc) begin
          hrs_nxt12 = hrs_r12;
        end
      end
      
      //normal run
      else if(run) begin
        if (hrs_r12==12 && min_r==59 && sec_r==59)
          hrs_nxt12=1;
        else begin
          if (min_r==59 && sec_r==59)
            hrs_nxt12= hrs_r12+1;
          else
            hrs_nxt12=hrs_r12;
        end
      end
    end
  
  // minutes block
  always@(*)
    begin
      min_nxt = min_r;
        // minutes setting
        if (state==2 && !run) begin
          // incrementing minute
          if (inc && !dec) begin
            if (min_r == 59)
              min_nxt = 0;
            else
              min_nxt = min_r + 1;
          end
          // decrementing minute
          else if (dec && !inc) begin
            if (min_r == 0)
              min_nxt = 59;
            else
              min_nxt = min_r - 1;
          end
          else if (dec && inc || !dec && !inc) begin
            min_nxt = min_r;
          end
        end
        
        // normal run
        else if (run) begin
          if (min_r==59 && sec_r==59)
            min_nxt=0;
          else begin
            if (sec_r==59)
              min_nxt=min_r+1;
            else
              min_nxt=min_r;
          end
        end
    end
  
  // seconds block
  always@(*)
    begin
      sec_nxt = sec_r;
        //  seconds setting 
        if (state==3 && !run)begin
          // incrementing seconds
          if (inc && !dec) begin
            if (sec_r == 59)
              sec_nxt = 0;
            else
              sec_nxt = sec_r + 1;
          end
          // decrementing seconds
          else if (dec && !inc) begin
            if (sec_r == 0)
              sec_nxt = 59;
            else
              sec_nxt = sec_r - 1;
          end
          else if (dec && inc || !dec && !inc) begin
            sec_nxt = sec_r;
          end
        end
        
        //normal run
        else if (run) begin
          if (sec_r==59)
            sec_nxt=0;
          else
            sec_nxt=sec_r+1;
        end
    end
  
  // AM_PM block
  always@(*)
    begin
      am_pm_nxt = am_pm_r;
      //AM_PM setting
      if (state==4 && !run) begin
        if (inc||dec)
          am_pm_nxt=~am_pm_r;
      end
      
      //normal run
      else if (run)begin
        if (hrs_r12==11 && min_r==59 && sec_r==59)
          am_pm_nxt=~am_pm_r;
        else
          am_pm_nxt=am_pm_r;
      end
    end
  
  // no.of days in month 
  always@(*)
    begin
      case(month_r)
        // jan,mar,may,jul,aug,oct,dec
        1,3,5,7,8,10,12: days_in_month = 31;
        
        //apr,jun,sep,nov
        4,6,9,11: days_in_month = 30;
        
        //feb
        2: begin
          if (year_r%4==0)
            days_in_month = 29;
          else
            days_in_month = 28;
          end
      endcase
    end
  
  // no.of days in previous month
  always@(*)
    begin
      case(month_r)
        1,2,4,6,8,9,11: days_in_month_prev=31;
        5,7,10,12: days_in_month_prev=30;
        3:begin
          if (year_r%4==0)
            days_in_month_prev = 29;
          else
            days_in_month_prev = 28;
        end
      endcase
    end
  
  // days block
  always@(*)
    begin
      day_nxt=day_r;
      //setting day
      if (state==5&&!run) begin
        // incrementing day
        if (inc&&!dec) begin
          if (day_r==days_in_month)
            day_nxt = 1;
          else if (day_r<days_in_month)
            day_nxt = day_r+1;
        end
        // decrementing day
        else if (dec && !inc) begin
          if (day_r==days_in_month)
            day_nxt = days_in_month-1;
          else if (day_r<days_in_month&&day_r!=1)
            day_nxt = day_r-1;
          else if (day_r==1)
            day_nxt= days_in_month_prev;
        end
        else if (dec&&inc || !dec&&!inc)
          day_nxt = day_r;
      end
      
      //normal run
      else if (run) begin
        if (day_r==days_in_month && hrs12==11 && min==59 && sec == 59 && am_pm==0)
          day_nxt=1;
        else if (day_r<days_in_month && hrs12==11 && min==59 && sec == 59 && am_pm==0)
          day_nxt=day_r+1;
      end  
    end
  
  //month block
  always@(*)
    begin
      month_nxt=month_r;
      if (state==6&&!run) begin
        // incrementing month
        if (inc&&!dec) begin
          if (month_r == 12)
            month_nxt = 1;
          else
            month_nxt = month_r+1;
        end
        // decrementing month
        else if (dec && !inc) begin
          if (month_r==1)
            month_nxt = 12;
          else
            month_nxt = month_r-1;
        end
        else if (inc&&dec || !inc&&!dec)
          month_nxt = month_r;
      end
      
      //normal run
      else if (run) begin
        if (month_r==12 && day_r==days_in_month && hrs12==11 && min==59 && sec == 59 && am_pm==0)
          month_nxt=1;
        else if (month_r!=12 && day_r==days_in_month && hrs12==11 && min==59 && sec == 59 && am_pm==0)
          month_nxt=month_r+1;
      end
    end
  
  // year block
  always@(*)
    begin
      year_nxt=year_r;
      if (state==7&&!run)begin
        // incrementing year
        if (inc&&!dec)
            year_nxt = year_r+1;
        // decrementing month
        else if (dec && !inc)
          year_nxt = year_r-1;
        else if (inc&&dec || !inc&&!dec)
          year_nxt = year_r;
      end
    end
  
  
  // sequential block
  always @(posedge clk or posedge rst)
      begin
        if (rst)
          begin
            sec_r <= 0;
            min_r <= 0;
            hrs_r12 <= 12;
            am_pm_r <= 0;
            day_r <= 1;
            month_r<=1;
            year_r<=2025;
          end
        
        else
          begin
            sec_r <= sec_nxt;
            min_r <= min_nxt;
            hrs_r12 <= hrs_nxt12;
            am_pm_r <= am_pm_nxt;
            day_r <= day_nxt;
            month_r<=month_nxt;
            year_r<=year_nxt;
          end
      end
  
endmodule
