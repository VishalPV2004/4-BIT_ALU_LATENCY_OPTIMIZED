module div(input [3:0] dividend, input [3:0] divisor, output [3:0] quotient, output [3:0] remainder);
    reg [3:0] q;
    reg [3:0] r;
    integer i;
    always @(*) begin
        q = 4'b0;
        r = 4'b0;
        if (divisor == 4'b0) begin
            q = 4'b0;
            r = dividend;
        end 
        else begin
            r = 4'b0;
            for (i = 3; i >= 0; i = i - 1) begin
            r = {r[2:0], dividend[i]};
            if (r >= divisor) begin
            r = r - divisor;
            q[i] = 1'b1;
        end 
        else begin
            q[i] = 1'b0;
        end
    end
    end
    end
    assign quotient = q;
    assign remainder = r;
endmodule