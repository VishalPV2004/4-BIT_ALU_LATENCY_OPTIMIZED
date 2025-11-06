module sub(input [3:0] a, input [3:0] b, output [3:0] diff, output borrow);
    wire [3:0] b_inv;
    wire cout;
    assign b_inv = ~b;
    add u0(.a(a), .b(b_inv), .cin(1'b1), .sum(diff), .cout(cout));
    assign borrow = ~cout;
endmodule