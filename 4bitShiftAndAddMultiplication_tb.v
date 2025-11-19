`include "./4bitShiftAndAddMultiplication.v"
module tb_shift_add_multiplier_4bit;
    reg clk = 0, reset = 0, start = 0;
    reg [3:0] multiplier, multiplicand;
    wire [7:0] product;
    wire done;

    shift_add_multiplier_4bit uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .multiplier(multiplier),
        .multiplicand(multiplicand),
        .product(product),
        .done(done)
    );

    always #5 clk = ~clk;

    initial begin
        reset = 1; start = 0; multiplier = 0; multiplicand = 0;
        #10 reset = 0;
        #10;

        multiplier = 4'b1010; // 10
        multiplicand = 4'b1001; // 9
        start = 1;
        #10 start = 0;

        wait(done);
        $display("Test 1: 10 x 9 = %d", product);

        #30;
        $finish;
    end
endmodule
