`timescale 1ns/1ps

module tb_comparator4bit;

    reg  [3:0] A;
    reg  [3:0] B;
    wire A_gt_B;
    wire A_eq_B;
    wire A_lt_B;

    integer i, j;
    integer pass_count;

    comparator4bit DUT (
        .A(A),
        .B(B),
        .A_gt_B(A_gt_B),
        .A_eq_B(A_eq_B),
        .A_lt_B(A_lt_B)
    );

    initial begin
        $dumpfile("comparator4bit.vcd");
        $dumpvars(0, tb_comparator4bit);

        pass_count = 0;
        A = 0;
        B = 0;

        $display(" A    B    A>B  A=B  A<B");
        $display("-------------------------");

        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                A = i;
                B = j;
                #10;

                if ((A_gt_B !== (i > j)) ||
                    (A_eq_B !== (i == j)) ||
                    (A_lt_B !== (i < j))) begin
                    $display("ERROR: A=%b B=%b", A, B);
                    $fatal(1, "Comparator mismatch");
                end

                pass_count = pass_count + 1;
                $display("%b  %b    %b    %b    %b",
                         A, B, A_gt_B, A_eq_B, A_lt_B);
            end
        end

        $display("-------------------------");
        $display("All %0d test cases passed!", pass_count);
        $finish;
    end

endmodule
