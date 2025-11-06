module shifter(input [3:0] a, input [1:0] amt, input dir, output reg [7:0] out);
    always @(*) begin
        case({dir,amt})
            3'b000: out = {4'b0, a};
            3'b001: out = {4'b0, a << 1};
            3'b010: out = {4'b0, a << 2};
            3'b011: out = {4'b0, a << 3};
            3'b100: out = {4'b0, a >> 1};
            3'b101: out = {4'b0, a >> 2};
            3'b110: out = {4'b0, a >> 3};
            default: out = 8'b0;
        endcase
    end
endmodule