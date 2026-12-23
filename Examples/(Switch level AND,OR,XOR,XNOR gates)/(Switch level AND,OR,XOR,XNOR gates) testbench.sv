module tb_switch_level_gates;
    reg  A, B, C;
    wire y_and, y_nand, y_xor, y_xnor;

    integer i;
    integer errors = 0;

    switch_level_gates uut (
        .A(A),
        .B(B),
        .C(C),
        .y_and(y_and),
        .y_nand(y_nand),
        .y_xor(y_xor),
        .y_xnor(y_xnor)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(1);

        for (i = 0; i < 8; i = i + 1) begin
            {A, B, C} = i[2:0];
            #10;
            if ((y_and  !== (A & B & C))  ||
                (y_nand !== ~(A & B & C)) ||
                (y_xor  !== (A ^ B ^ C))  ||
                (y_xnor !== ~(A ^ B ^ C))) begin
                $display("FAIL: ABC=%b%b%b | Got AND=%b NAND=%b XOR=%b XNOR=%b",
                         A, B, C, y_and, y_nand, y_xor, y_xnor);
                errors = errors + 1;
            end
        end

        if (errors == 0)
            $display("PASS: switch_level_gates passed all 8 truth table vectors!");
        else
            $display("FAIL: switch_level_gates had %0d errors.", errors);
        $finish;
    end
endmodule
