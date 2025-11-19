`include "./halfAdder.v"
module fullAdder  (
   A,B,Cin,Cout,Sum
);

    input  wire A,B,Cin;
    output wire Cout,Sum;

    wire Sum1,Cout1,Cout2;

halfAdder hA1 (.A(A),.B(B),.Sum(Sum1),.Cout(Cout1));
halfAdder hA2 (.A(Sum1),.B(Cin),.Sum(Sum),.Cout(Cout2));

assign Cout = Cout1 | Cout2;

endmodule