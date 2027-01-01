// ---------------- Scoreboard ----------------
  class fifo_scoreboard;
    mailbox #(fifo_txn) inm2scb;
    mailbox #(fifo_txn) outm2scb;
    bit [7:0] exp_q[$];
    int unsigned n_pass, n_fail;

    function new(mailbox #(fifo_txn) inm2scb,mailbox #(fifo_txn) outm2scb);
      this.inm2scb = inm2scb;
      this.outm2scb = outm2scb;
    endfunction

    task run_in();
      fifo_txn tr;
      forever begin
        inm2scb.get(tr);
        if (tr.op == WRITE) begin
          exp_q.push_back(tr.data);
          $display ("in scoreboard - %p %t",exp_q,$time);
        end
      end
    endtask
      
     task run_out();
       fifo_txn tr;
       bit [7:0] expd;
       forever begin
         outm2scb.get(tr);
         #1;
         $display ("out scoreboard  - %p %t",exp_q,$time);
         if (tr.op == READ) begin
           if (exp_q.size() == 0) begin
             n_fail++;
             $error("READ from model-empty FIFO, DUT returned 0x%02h",tr.data);
           end 
           else begin
             expd = exp_q.pop_front();
             if (expd == tr.data) begin
               n_pass++;
               $display ("expected output %h",expd);
             end
             else begin
               n_fail++;
               $error("Mismatch: expected 0x%02h, got 0x%02h", expd, tr.data);
             end
          end
        end
      end
    endtask

    function void report();
      $display("SCOREBOARD: pass=%0d fail=%0d leftover_in_model=%0d",
               n_pass, n_fail, exp_q.size());
    endfunction
  endclass