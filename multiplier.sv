module Adder1bit (
    input a,
    input b,
    input c_in,
    output o,
    output c_out
);
    assign o = a ^ b ^ c_in;
    assign c_out = (a & b) | (a & c_in) | (b & c_in);
endmodule

module FullAdder (
    input [15:0] a, 
    input [15:0] b,
    output reg [15:0] o
);
    wire c;
    wire [14:0] carryovers;

    Adder1bit adder1 (a[0], b[0], 1'b0, o[0], carryovers[0]);
    Adder1bit adder2 (a[1], b[1], carryovers[0], o[1], carryovers[1]);
    Adder1bit adder3 (a[2], b[2], carryovers[1], o[2], carryovers[2]);
    Adder1bit adder4 (a[3], b[3], carryovers[2], o[3], carryovers[3]);
    Adder1bit adder5 (a[4], b[4], carryovers[3], o[4], carryovers[4]);
    Adder1bit adder6 (a[5], b[5], carryovers[4], o[5], carryovers[5]);
    Adder1bit adder7 (a[6], b[6], carryovers[5], o[6], carryovers[6]);
    Adder1bit adder8 (a[7], b[7], carryovers[6], o[7], carryovers[7]);
    Adder1bit adder9 (a[8], b[8], carryovers[7], o[8], carryovers[8]);
    Adder1bit adder10 (a[9], b[9], carryovers[8], o[9], carryovers[9]);
    Adder1bit adder11 (a[10], b[10], carryovers[9], o[10], carryovers[10]);
    Adder1bit adder12 (a[11], b[11], carryovers[10], o[11], carryovers[11]);
    Adder1bit adder13 (a[12], b[12], carryovers[11], o[12], carryovers[12]);
    Adder1bit adder14 (a[13], b[13], carryovers[12], o[13], carryovers[13]);
    Adder1bit adder15 (a[14], b[14], carryovers[13], o[14], carryovers[14]);
    Adder1bit adder16 (a[15], b[15], carryovers[14], o[15], c);
endmodule

module Multiplier (
    input [7:0] a, 
    input [7:0] b,
    output reg [15:0] o
);
    wire [15:0] p0, p1, p2, p3, p4, p5, p6, p7; // Products
    wire [15:0] s0, s1, s2, s3, s4, s5; // Sums

    assign p0 = {8'b00000001, ~(a[7] & b[0]), a[6:0] & {b[0], b[0], b[0], b[0], b[0], b[0], b[0]}};
    assign p1 = {7'b0000000, ~(a[7] & b[1]), a[6:0] & {b[1], b[1], b[1], b[1], b[1], b[1], b[1]}, 1'b0};
    assign p2 = {6'b000000, ~(a[7] & b[2]), a[6:0] & {b[2], b[2], b[2], b[2], b[2], b[2], b[2]}, 2'b00};
    assign p3 = {5'b00000, ~(a[7] & b[3]), a[6:0] & {b[3], b[3], b[3], b[3], b[3], b[3], b[3]}, 3'b000};
    assign p4 = {4'b0000, ~(a[7] & b[4]), a[6:0] & {b[4], b[4], b[4], b[4], b[4], b[4], b[4]}, 4'b0000};
    assign p5 = {3'b000, ~(a[7] & b[5]), a[6:0] & {b[5], b[5], b[5], b[5], b[5], b[5], b[5]}, 5'b00000};
    assign p6 = {2'b00, ~(a[7] & b[6]), a[6:0] & {b[6], b[6], b[6], b[6], b[6], b[6], b[6]}, 6'b000000};
    assign p7 = {1'b1, (a[7] & b[7]), ~(a[6:0] & {b[7], b[7], b[7], b[7], b[7], b[7], b[7]}), 7'b0000000};

    FullAdder fadder1 (p0, p1, s0);
    FullAdder fadder2 (p2, p3, s1);
    FullAdder fadder3 (p4, p5, s2);
    FullAdder fadder4 (p6, p7, s3);
    FullAdder fadder5 (s0, s1, s4);
    FullAdder fadder6 (s2, s3, s5);
    FullAdder fadder7 (s4, s5, o);
endmodule