module mux2 #(
  parameter WD = 7
) (
  output [WD-1:0] out,
  input  [WD-1:0] in0,
  input  [WD-1:0] in1,
  input           sel_i
);

  reg [WD-1:0] I;
  always_comb begin
    case (sel_i)
      1'b0: I = in0;
      1'b1: I = in1;
    endcase
  end
  assign out = I;

endmodule
