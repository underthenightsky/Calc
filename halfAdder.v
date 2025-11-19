module halfAdder (
    A,B,Sum,Cout
);
  input wire A,B;
  output wire Sum,Cout;
   assign Sum = A^B;
   assign  Cout = A&B;

endmodule