module prog_counter #(
  parameter int WD = 8  // Default counter width (8-bit)
) (
  input  logic          clk_i,
  input  logic          rst_ni,        // Active-low reset
  input  logic          en_i,          // Counter enable
  input  logic          init_count_i,  // Initialize to initial val
  input  logic [WD-1:0] init_val_i,    // Initial val
  input  logic [WD-1:0] step_sz_i,
  input  logic [WD-1:0] limit_i,       // Programmable limit_i
  output logic [WD-1:0] cur_count_o,   // Current counter value
  output logic          term_count_o   // Terminal count flag
);

  logic [WD-1:0] count;  // Internal counter value

  // Counter logic with asynchronous reset
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) count <= '0;  // Reset counter to 0
    else begin
      if (init_count_i)  // Restart count
        count <= init_val_i;  // Set current count to initial value
      else if (en_i) begin
        if (count == limit_i) count <= '0;  // Wrap around to 0 when limit_i is reached
        else count <= count + step_sz_i;  // Increment counter
      end
    end
  end

  // Terminal count logic
  assign term_count_o = (count == limit_i);

  // Output assignment
  assign cur_count_o  = count;

endmodule
