`include "./fullAdder.v"

module FourbitAdder (
  input [3:0]  A,input [3:0]  B, input Cin, output[3:0] Sum,output Cout
);

wire [2:0]C ;

fullAdder fA0 (.A(A[0]),.B(B[0]),.Cin(Cin),.Sum(Sum[0]),.Cout(C[0]));
fullAdder fA1 (.A(A[1]),.B(B[1]),.Cin(C[0]),.Sum(Sum[1]),.Cout(C[1]));
fullAdder fA2 (.A(A[2]),.B(B[2]),.Cin(C[1]),.Sum(Sum[2]),.Cout(C[2]));
fullAdder fA3 (.A(A[3]),.B(B[3]),.Cin(C[2]),.Sum(Sum[3]),.Cout(Cout));

endmodule
