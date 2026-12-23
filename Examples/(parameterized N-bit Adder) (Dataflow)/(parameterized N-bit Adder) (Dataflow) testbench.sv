`timescale 1ns/1ps

module tb_parameterized_adder;
    localparam N = 8;

    reg  [N-1:0] A;
    reg  [N-1:0] B;
    reg          cin;
    wire [N-1:0] sum;
    wire         cout;

    reg  [N:0]   expected;
    integer      i;
    integer      errors = 0;

    parameterized_adder #(.N(N)) uut (
        .A(A),
        .B(B),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    task check_add;
        input [N-1:0] in_a;
        input [N-1:0] in_b;
        input         in_c;
        begin
            A = in_a; B = in_b; cin = in_c;
            #10;
            expected = in_a + in_b + in_c;
            if ({cout, sum} !== expected) begin
                $display("FAIL: A=%0d, B=%0d, cin=%b | Got {cout,sum}=%0d, Expected=%0d",
                         A, B, cin, {cout, sum}, expected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(1);

        check_add(8'd0,   8'd0,   1'b0);
        check_add(8'd255, 8'd0,   1'b1);
        check_add(8'd255, 8'd255, 1'b1);
        check_add(8'd170, 8'd85,  1'b0);

        for (i = 0; i < 20; i = i + 1) begin
            check_add($random, $random, $random % 2);
        end

        if (errors == 0)
            $display("PASS: parameterized_adder (N=%0d) passed all test cases!", N);
        else
            $display("FAIL: parameterized_adder had %0d errors.", errors);
        $finish;
    end
endmodule
