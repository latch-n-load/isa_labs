module srff (
  input  logic clk_i,
  input logic set_i,
  input logic reset_i,
  output reg   q
);

  always_ff @(posedge clk_i) begin

    if (set_i == 1) begin
      q <= 1;
    end else if (reset_i == 1) begin
      q <= 0;
    end else if (set_i == 0 & reset_i == 0) begin
      q <= q;
    end
  end
endmodule
