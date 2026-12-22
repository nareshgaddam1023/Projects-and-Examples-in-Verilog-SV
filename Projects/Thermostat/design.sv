module automaticTemp(input clk,rst,input[6:0]temp,output [6:0]thermostatreading, output cool,heat);
  
  reg [3:0] cooler_cycle_count_r,cooler_cycle_count_nxt,heater_cycle_count_r,heater_cycle_count_nxt,wait_cycle_count_r,wait_cycle_count_nxt;
  reg [2:0] stop_cycle_count_r,stop_cycle_count_nxt;
  reg last_was_cooling_r,last_was_cooling_nxt,last_was_heating_r,last_was_heating_nxt;
  reg [6:0] thermostatreading_r,thermostatreading_nxt;
  reg cool_r,cool_nxt,heat_r,heat_nxt;
  
  assign thermostatreading=thermostatreading_r;
  assign cool=cool_r;
  assign heat=heat_r;
  
  
  parameter RESET=3'b0;
  parameter COOLER=3'b1;
  parameter HEATER=3'b10;
  parameter WAIT=3'b11;
  parameter THERMOSTAT=3'b100;
  parameter STOP=3'b101;
  
  reg [2:0] state_r,state_nxt;
  
  always@(*)
    begin
      state_nxt = state_r;
      cooler_cycle_count_nxt=cooler_cycle_count_r;
      heater_cycle_count_nxt=heater_cycle_count_r;
      wait_cycle_count_nxt= wait_cycle_count_r;
      last_was_cooling_nxt = last_was_cooling_r;
      last_was_heating_nxt = last_was_heating_r;
      stop_cycle_count_nxt= stop_cycle_count_r;
      thermostatreading_nxt=thermostatreading_r;
      cool_nxt = cool_r;
      heat_nxt = heat_r;
      case(state_r)
        RESET: begin
          last_was_cooling_nxt=0;
          last_was_heating_nxt=0;
          cool_nxt=0;
          heat_nxt=0;
          thermostatreading_nxt=temp;
          if (temp>40)begin
            cool_nxt=1;
            heat_nxt=0;
            state_nxt=COOLER;
          end
          else if (temp<20)begin
            cool_nxt=0;
            heat_nxt=1;
            state_nxt=HEATER;
          end
          else begin
            thermostatreading_nxt=temp;
            state_nxt=THERMOSTAT;
          end
        end
        
        COOLER: begin
          cool_nxt=1;
          heat_nxt=0;
          if (cooler_cycle_count_r==14) begin
            cooler_cycle_count_nxt=0;
            wait_cycle_count_nxt=0;
            last_was_cooling_nxt=1;
            last_was_heating_nxt=0;
            state_nxt=WAIT;
          end
          else
            cooler_cycle_count_nxt=cooler_cycle_count_r+1;
        end
        
        HEATER: begin
          cool_nxt=0;
          heat_nxt=1;
          if (heater_cycle_count_r==9) begin
            heater_cycle_count_nxt=0;
            wait_cycle_count_nxt=0;
            last_was_heating_nxt=1;
            last_was_cooling_nxt=0;
            state_nxt=WAIT;
          end
          else
            heater_cycle_count_nxt=heater_cycle_count_r+1;
        end
        
        WAIT: begin
          cool_nxt=0;
          heat_nxt=0;
          if (last_was_heating_r) begin
            if (wait_cycle_count_r==9)begin
              wait_cycle_count_nxt=0;
              state_nxt=THERMOSTAT;
            end
            else
              wait_cycle_count_nxt= wait_cycle_count_r+1;
          end
          else if (last_was_cooling_r)begin
            if (wait_cycle_count_r==4)begin
              wait_cycle_count_nxt=0;
              state_nxt=THERMOSTAT;
            end
            else
              wait_cycle_count_nxt= wait_cycle_count_r+1;
          end
        end
        
        THERMOSTAT: begin
          if (wait_cycle_count_r==0)begin
            if (last_was_cooling_r) begin
              thermostatreading_nxt=thermostatreading_r-15;
              wait_cycle_count_nxt = 1;
              last_was_cooling_nxt=0;
            end
            else if (last_was_heating_r)begin
              thermostatreading_nxt=thermostatreading_r+10;
              wait_cycle_count_nxt = 1;
              last_was_heating_nxt=0;
            end
          end
          else begin
            if (thermostatreading_r>40) begin
              cool_nxt=1;
              heat_nxt=0;
              state_nxt=COOLER;
            end
            else if (thermostatreading_r<20) begin
              heat_nxt=1;
              cool_nxt=0;
              state_nxt=HEATER;
            end
            else if ((thermostatreading_r>20)&&(thermostatreading_r<40)) begin
              if (stop_cycle_count_r==4)begin
                stop_cycle_count_nxt=0;
                state_nxt=STOP;
              end
              else begin
                stop_cycle_count_nxt=stop_cycle_count_r+1;
                state_nxt=THERMOSTAT;
              end
            end
          end
        end
        
        STOP: begin
          cool_nxt = 0;
          heat_nxt = 0;
          thermostatreading_nxt=0;
          state_nxt = STOP;
        end
      endcase
    end
  
  always@(posedge clk or posedge rst)
    begin
      if (rst) begin
        cooler_cycle_count_r<=0;
        heater_cycle_count_r<=0;
        wait_cycle_count_r<=0;
        stop_cycle_count_r<=0;
        state_r<=RESET;
        cool_r<=0;
        heat_r<=0;
        last_was_cooling_r<=0;
        last_was_heating_r<=0;
        thermostatreading_r<=temp;
      end
      else begin
        cooler_cycle_count_r<=cooler_cycle_count_nxt;
        heater_cycle_count_r<=heater_cycle_count_nxt;
        wait_cycle_count_r<=wait_cycle_count_nxt;
        stop_cycle_count_r<=stop_cycle_count_nxt;
        state_r<=state_nxt;
        last_was_cooling_r<=last_was_cooling_nxt;
        last_was_heating_r<=last_was_heating_nxt;
        cool_r<=cool_nxt;
        heat_r<=heat_nxt;
        thermostatreading_r<=thermostatreading_nxt;
      end
    end
endmodule
