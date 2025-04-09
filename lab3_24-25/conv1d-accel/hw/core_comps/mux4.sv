module mux4 #(
  parameter WD = 8
) (
  output [WD-1:0] out,
  input  [WD-1:0] in0,
  input  [WD-1:0] in1,
  input  [WD-1:0] in2,
  input  [WD-1:0] in3,
  input  [   1:0] sel_i
);

  reg [WD-1:0] I;
  always_comb begin
    case (sel_i)
      2'b00: I = in0;
      2'b01: I = in1;
      2'b10: I = in2;
      2'b11: I = in3;
    endcase
  end
  assign out = I;
endmodule
