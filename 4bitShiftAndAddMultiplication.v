module shift_add_multiplier_4bit (
    input wire clk,
    input wire reset,
    input wire start,
    input wire [3:0] multiplier,
    input wire [3:0] multiplicand,
    output reg [7:0] product,
    output reg done
);
    reg [3:0] count;
    reg [7:0] acc;
    reg [3:0] A, B;
    reg working;
    
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            acc <= 8'b0;
            count <= 4'b0;
            done <= 0;
            product <= 8'b0;
            working <= 0;
        end else if (start && !working) begin
            // Initialize on start
            acc <= {4'b0, multiplier};
            A <= multiplier;
            B <= multiplicand;
            count <= 4;
            done <= 0;
            working <= 1;
        end else if (working && count > 0) begin
            if (acc[0]) acc[7:4] <= acc[7:4] + B;
            acc <= acc >> 1;
            count <= count - 1;
            if (count == 1) begin
                product <= acc[7:0];
                done <= 1;
                working <= 0;
            end
        end
    end
endmodule
