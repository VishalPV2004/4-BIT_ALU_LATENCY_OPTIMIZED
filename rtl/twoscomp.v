module twoscomp (
    input  [3:0] a,
    output [7:0] result
);
    wire [3:0] comp;
    wire cout;

    // 2's complement = invert + 1
    assign {cout, comp} = (~a) + 4'b0001;

    // Put it in lower 4 bits of 8-bit result
    assign result = {4'b0000, comp};
endmodule
