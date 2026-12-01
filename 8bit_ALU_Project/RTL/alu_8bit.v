
module alu_8bit (
    input  [7:0] a,
    input  [7:0] b,
    input  [2:0] op,
    output reg [7:0] result,
    output reg       carry,
    output           zero
);

    reg  [8:0]  tmp;
    wire [15:0] product;

    assign product = a * b;
    assign zero = (result == 8'b0);

    always @(*) begin
        tmp = 9'b0;
        carry = 1'b0;
        result = 8'b0;

        case (op)

            3'b000: begin
                tmp = {1'b0, a} + {1'b0, b};
                result = tmp[7:0];
                carry = tmp[8];
            end

            3'b001: begin
                tmp = {1'b0, a} - {1'b0, b};
                result = tmp[7:0];
                carry = tmp[8];
            end

            3'b010: result = a & b;

            3'b011: result = a | b;

            3'b100: result = a ^ b;

            3'b101: begin
                result = product[7:0];
                carry = |product[15:8];
            end

            default: begin
                result = 8'b0;
                carry = 1'b0;
            end

        endcase
    end

endmodule
