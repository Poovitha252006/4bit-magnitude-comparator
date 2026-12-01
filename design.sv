`timescale 1ns/1ps

module comparator4bit (
    input  [3:0] A,
    input  [3:0] B,
    output A_gt_B,
    output A_eq_B,
    output A_lt_B
);

    wire [3:0] E;
    wire [3:0] G;
    wire [3:0] L;

    // Equality, greater-than and less-than terms for each bit
    assign E = A ~^ B;
    assign G = A & ~B;
    assign L = ~A & B;

    // Magnitude comparison: MSB has the highest priority
    assign A_gt_B =
        G[3] |
        (E[3] & G[2]) |
        (E[3] & E[2] & G[1]) |
        (E[3] & E[2] & E[1] & G[0]);

    assign A_eq_B = E[3] & E[2] & E[1] & E[0];

    assign A_lt_B =
        L[3] |
        (E[3] & L[2]) |
        (E[3] & E[2] & L[1]) |
        (E[3] & E[2] & E[1] & L[0]);

endmodule
