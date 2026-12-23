// Code your testbench here
// or browse Examples
// Code your testbench here
// or browse Examples
module tb_second_biggest;
    reg  [7:0] A, B, C;
    wire [7:0] second_max;

    integer errors = 0;

    second_biggest uut (
        .A(A),
        .B(B),
        .C(C),
        .second_max(second_max)
    );

    task check_median;
        input [7:0] in_a, in_b, in_c, exp_val;
        begin
            A = in_a; B = in_b; C = in_c;
            #10;
            if (second_max !== exp_val) begin
                $display("FAIL: A=%0d, B=%0d, C=%0d | Got=%0d, Expected=%0d",
                         A, B, C, second_max, exp_val);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(1);

        check_median(8'd10, 8'd20, 8'd30, 8'd20);
        check_median(8'd10, 8'd30, 8'd20, 8'd20);
        check_median(8'd20, 8'd10, 8'd30, 8'd20);
        check_median(8'd20, 8'd30, 8'd10, 8'd20);
        check_median(8'd30, 8'd10, 8'd20, 8'd20);
        check_median(8'd30, 8'd20, 8'd10, 8'd20);

        check_median(8'd50, 8'd50, 8'd10, 8'd50);
        check_median(8'd10, 8'd50, 8'd50, 8'd50);
        check_median(8'd50, 8'd10, 8'd50, 8'd50);
        check_median(8'd99, 8'd99, 8'd99, 8'd99);

        if (errors == 0)
            $display("PASS: second_biggest passed all permutation and duplicate checks!");
        else
            $display("FAIL: second_biggest had %0d errors.", errors);
        $finish;
    end
endmodule
