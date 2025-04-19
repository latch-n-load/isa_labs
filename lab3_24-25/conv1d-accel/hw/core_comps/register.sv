module register #(
  parameter WIDTH = 8
) (
  input  wire             clk,
  input  wire             rst_n,
  input  wire             en,
  input wire clr,
  input  wire [WIDTH-1:0] d,
  output reg  [WIDTH-1:0] q
);

  always_ff @(posedge clk or posedge rst_n) begin
    if (!rst_n) begin
      q <= '0;
    end else if (clr) begin
      q <= '0;
    end else if (en) begin
      q <= d;
    end
  end

endmodule
