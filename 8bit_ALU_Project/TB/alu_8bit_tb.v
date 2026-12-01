
`timescale 1ns/1ps

module alu_8bit_tb;

    reg [7:0] a, b;
    reg [2:0] op;
    wire [7:0] result;
    wire carry, zero;

    integer errors = 0;

    alu_8bit dut (
        .a(a),
        .b(b),
        .op(op),
        .result(result),
        .carry(carry),
        .zero(zero)
    );

    task check(
        input [7:0] exp_result,
        input exp_carry,
        input exp_zero
    );
    begin
        #1;
        if (result !== exp_result ||
            carry !== exp_carry ||
            zero !== exp_zero) begin

            errors = errors + 1;

            $display("FAIL op=%b a=%0d b=%0d -> res=%0d c=%b z=%b (exp %0d %b %b)",
                op, a, b, result, carry, zero,
                exp_result, exp_carry, exp_zero);
        end
        else
            $display("PASS op=%b a=%0d b=%0d -> res=%0d c=%b z=%b",
                op, a, b, result, carry, zero);
    end
    endtask

    initial begin

        $dumpfile("alu.vcd");
        $dumpvars(0, alu_8bit_tb);

        // ADD
        op = 3'b000; a = 8'd20; b = 8'd30;
        check(8'd50, 1'b0, 1'b0);

        a = 8'd200; b = 8'd100;
        check(8'd44, 1'b1, 1'b0);

        a = 8'd0; b = 8'd0;
        check(8'd0, 1'b0, 1'b1);

        // SUB
        op = 3'b001; a = 8'd50; b = 8'd20;
        check(8'd30, 1'b0, 1'b0);

        a = 8'd25; b = 8'd25;
        check(8'd0, 1'b0, 1'b1);

        a = 8'd10; b = 8'd20;
        check(8'd246, 1'b1, 1'b0);

        // AND / OR / XOR
        a = 8'b1100_1100;
        b = 8'b1010_1010;

        op = 3'b010;
        check(8'b1000_1000, 1'b0, 1'b0);

        op = 3'b011;
        check(8'b1110_1110, 1'b0, 1'b0);

        op = 3'b100;
        check(8'b0110_0110, 1'b0, 1'b0);

        a = 8'hFF; b = 8'hFF; op = 3'b100;
        check(8'd0, 1'b0, 1'b1);

        // MUL
        op = 3'b101; a = 8'd7; b = 8'd6;
        check(8'd42, 1'b0, 1'b0);

        a = 8'd20; b = 8'd20;
        check(8'd144, 1'b1, 1'b0);

        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("%0d TEST(S) FAILED", errors);

        $finish;
    end

endmodule

