module mul(input [3:0] a, input [3:0] b, output [7:0] product);
    wire [3:0] pp0,pp1,pp2,pp3;
    assign pp0 = b[0] ? a : 4'b0;
    assign pp1 = b[1] ? a : 4'b0;
    assign pp2 = b[2] ? a : 4'b0;
    assign pp3 = b[3] ? a : 4'b0;
    wire [7:0] s1 = {4'b0,pp0} + {3'b0,pp1,1'b0};
    wire [7:0] s2 = {2'b0,pp2,2'b0} + {1'b0,pp3,3'b0};
    assign product = s1 + s2;
endmodule
