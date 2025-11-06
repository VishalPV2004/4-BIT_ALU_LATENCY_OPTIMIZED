module alu_top(
    input [3:0] A, B,
    input [2:0] opcode,
    input [1:0] shamt,
    input shdir,
    output reg [7:0] result,
    output reg carry_out
);

wire [3:0] add_sum, sub_diff;
wire add_cout, sub_borrow;
wire [7:0] mul_prod, logic_out, shift_out, pop_out, twos_out;
wire [3:0] div_q, div_r;

// Instantiate all operation modules
add      u_add(.a(A), .b(B), .cin(1'b0), .sum(add_sum), .cout(add_cout));
sub      u_sub(.a(A), .b(B), .diff(sub_diff), .borrow(sub_borrow));
mul      u_mul(.a(A), .b(B), .product(mul_prod));
div      u_div(.dividend(A), .divisor(B), .quotient(div_q), .remainder(div_r));
logic    u_logic(.a(A), .b(B), .op(opcode), .out(logic_out));
shifter  u_sh(.a(A), .amt(shamt), .dir(shdir), .out(shift_out));
popcount u_pop(.a(A), .out(pop_out));
twoscomp u_twos(.a(A), .result(twos_out));  // new module instance

reg pulse_flag;  // internal pulse tracker

always @(*) begin
    result = 8'b0;
    carry_out = 1'b0;
    pulse_flag = 1'b0;

    case (opcode)
        3'b000: begin result = {4'b0, add_sum}; pulse_flag = add_cout; end
        3'b001: begin result = {4'b0, sub_diff}; pulse_flag = sub_borrow; end
        3'b010: result = mul_prod;
        3'b011: result = {4'b0, div_q};
        3'b100: result = logic_out;
        3'b101: result = shift_out;
        3'b110: result = pop_out;
        3'b111: result = twos_out;  
        default: result = 8'b0;
    endcase
end

// carry_out self-clearing mechanism for each operation
always @(posedge pulse_flag or negedge pulse_flag) begin
    carry_out <= pulse_flag;
    if (pulse_flag)
        #1 carry_out <= 1'b0;  
end

endmodule
