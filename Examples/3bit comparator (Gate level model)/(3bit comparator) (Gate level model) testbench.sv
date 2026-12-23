module tb_comparator_3bit;
    reg  [2:0] A;
    reg  [2:0] B;
    wire       A_greater;
    wire       A_equal;
    wire       A_less;

    integer i, j;
    integer errors = 0;

    comparator_3bit uut (
        .A(A),
        .B(B),
        .A_greater(A_greater),
        .A_equal(A_equal),
        .A_less(A_less)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(1);

        for (i = 0; i < 8; i = i + 1) begin
            for (j = 0; j < 8; j = j + 1) begin
                A = i[2:0];
                B = j[2:0];
                #10;
                if ((A_greater !== (A > B)) || 
                    (A_equal   !== (A == B)) || 
                    (A_less    !== (A < B))) begin
                    $display("FAIL: A=%b, B=%b | Got G=%b E=%b L=%b", A, B, A_greater, A_equal, A_less);
                    errors = errors + 1;
                end
            end
        end

        if (errors == 0)
            $display("PASS: comparator_3bit passed all 64 test cases!");
        else
            $display("FAIL: comparator_3bit had %0d errors.", errors);
        $finish;
    end
endmodule
