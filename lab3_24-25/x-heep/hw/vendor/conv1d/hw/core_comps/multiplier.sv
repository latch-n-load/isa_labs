module multiplier #(
  parameter WD = 8
) (
  input  signed     [  WD-1:0] IN1,
  input  signed     [  WD-1:0] IN2,
  output reg signed [2*WD-1:0] OUT
);

  always @(IN1 or IN2) begin
    OUT = IN1 * IN2;
  end

endmodule
