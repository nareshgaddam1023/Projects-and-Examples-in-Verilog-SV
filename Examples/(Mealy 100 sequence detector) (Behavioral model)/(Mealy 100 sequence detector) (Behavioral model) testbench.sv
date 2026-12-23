module tb_seq_detector_mealy;
    reg  clk;
    reg  rst;
    reg  din;
    wire detected;

    reg [0:10] test_stream     = 11'b10010010100;
    reg [0:10] expected_detect = 11'b00100100001;

    integer i;
    integer errors = 0;

    seq_detector_mealy uut (
        .clk(clk),
        .rst(rst),
        .din(din),
        .detected(detected)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(1);

        rst = 1;
        din = 0;
        @(posedge clk);
        #1 rst = 0;

        for (i = 0; i < 11; i = i + 1) begin
            din = test_stream[i];
            #2;
            if (detected !== expected_detect[i]) begin
                $display("FAIL at bit %0d (din=%b): Got detected=%b, Expected=%b",
                         i, din, detected, expected_detect[i]);
                errors = errors + 1;
            end
            @(posedge clk);
        end

        if (errors == 0)
            $display("PASS: seq_detector_mealy passed all sequence checks!");
        else
            $display("FAIL: seq_detector_mealy had %0d errors.", errors);
        $finish;
    end
endmodule
