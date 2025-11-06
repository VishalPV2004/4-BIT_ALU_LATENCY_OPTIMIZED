module logic(input [3:0] a, input [3:0] b, input [2:0] op, output reg [7:0] out);
    always @(*) begin
        case(op)
            3'b000: out = {4'b0, a & b};
            3'b001: out = {4'b0, a | b};
            3'b010: out = {4'b0, a ^ b};
            3'b011: out = {4'b0, ~(a | b)};
            3'b100: out = {4'b0, ~(a & b)};
            3'b101: out = {4'b0, ~(a ^ b)};
        default: out = 8'b0;
        endcase
    end
endmodule