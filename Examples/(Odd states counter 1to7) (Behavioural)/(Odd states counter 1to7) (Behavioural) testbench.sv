module tb_odd_updown_counter;
    reg        clk;
    reg        rst;
    reg        up_down;
    wire [2:0] count;

    reg [2:0] expected_seq [0:8];
    integer   i;
    integer   errors = 0;

    odd_updown_counter uut (
        .clk(clk),
        .rst(rst),
        .up_down(up_down),
        .count(count)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
      $dumpvars(0);

        expected_seq[0] = 3'd1;
        expected_seq[1] = 3'd3;
        expected_seq[2] = 3'd5;
        expected_seq[3] = 3'd7;
        expected_seq[4] = 3'd1;
        expected_seq[5] = 3'd7;
        expected_seq[6] = 3'd5;
        expected_seq[7] = 3'd3;
        expected_seq[8] = 3'd1;

        rst = 1;
        up_down = 1;
        @(posedge clk);
        #1;
        if (count !== expected_seq[0]) begin
            $display("FAIL on Reset: Got %0d, Expected %0d", count, expected_seq[0]);
            errors = errors + 1;
        end

        rst = 0;
        for (i = 1; i <= 8; i = i + 1) begin
            up_down = (i <= 4) ? 1'b1 : 1'b0;
            @(posedge clk);
            #1;
            if (count !== expected_seq[i]) begin
                $display("FAIL at step %0d (up_down=%b): Got %0d, Expected %0d",
                         i, up_down, count, expected_seq[i]);
                errors = errors + 1;
            end
        end

        if (errors == 0)
            $display("PASS: odd_updown_counter passed all up/down wrap-around checks!");
        else
            $display("FAIL: odd_updown_counter had %0d errors.", errors);
        $finish;
    end
  
endmodule
