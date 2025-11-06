module popcount(input [3:0] a, output [7:0] out);
    wire [2:0] pc;
    assign pc = a[0] + a[1] + a[2] + a[3];
    assign out = {5'b0, pc};
endmodule
