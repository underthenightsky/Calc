module dFF (
    input D, input clk, input reset, output reg Q
);
// either declare all variables completely in the module ports section 
// or declare it completely inside the module 
    always @(posedge clk ) begin
        if (reset == 1'b1) begin
          Q<=1'b0;
        end
        else begin
          Q<=D;
        end
    end

endmodule

module eightBitShiftReg (
    input In, input clk, input reset, output [7:0] Out
);
/* We need to keep an external list of the previous values at each of these flip flops as they will not retain them once we exit the scope of this module */
   wire [7:0] d;
   // cant instatiate modules inside always blocks

    dFF d0 (.D(In),      .clk(clk), .reset(reset), .Q(d[0]));
    dFF d1 (.D(d[0]),    .clk(clk), .reset(reset), .Q(d[1]));
    dFF d2 (.D(d[1]),    .clk(clk), .reset(reset), .Q(d[2]));
    dFF d3 (.D(d[2]),    .clk(clk), .reset(reset), .Q(d[3]));
    dFF d4 (.D(d[3]),    .clk(clk), .reset(reset), .Q(d[4]));
    dFF d5 (.D(d[4]),    .clk(clk), .reset(reset), .Q(d[5]));
    dFF d6 (.D(d[5]),    .clk(clk), .reset(reset), .Q(d[6]));
    dFF d7 (.D(d[6]),    .clk(clk), .reset(reset), .Q(d[7]));

    assign Out = d;

endmodule