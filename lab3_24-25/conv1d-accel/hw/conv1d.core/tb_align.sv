module align_tb;

// Parameters
localparam CLK_PERIOD = 10;

// Signals
logic clk;
logic rst_n;
logic [31:0] data_in;
logic [31:0] addr_in;
logic [31:0] smpl_wt_bound;
logic word1o2;
logic [31:0] in_smpl_word1_o;
logic [31:0] in_smpl_word2_o;
logic [31:0] wt_word1_o;
logic [31:0] wt_word2_o;

// Instantiate the DUT
align dut (
    .clk(clk),
    .rst_n(rst_n),
    .data_in(data_in),
    .addr_in(addr_in),
    .smpl_wt_bound(smpl_wt_bound),
    .word1o2(word1o2),
    .in_smpl_word1_o(in_smpl_word1_o),
    .in_smpl_word2_o(in_smpl_word2_o),
    .wt_word1_o(wt_word1_o),
    .wt_word2_o(wt_word2_o)
);

// Clock generation
initial begin
    clk = 0;
    forever #(CLK_PERIOD/2) clk = ~clk;
end

// Test sequence
initial begin
    // Initialize signals
    rst_n = 0;
    data_in = 0;
    addr_in = 0;
    smpl_wt_bound = 32'h00001000; // Sample/weight boundary at 0x1000
    word1o2 = 0;
    
    // Reset sequence
    #20;
    rst_n = 1;
    #5;
    
    // Test case 1: Input sample word1 (aligned)
    $display("Test case 1: Input sample word1 (aligned)");
    addr_in = 32'h00000000; // Sample address, word1
    data_in = 32'hAABBCCDD;
    word1o2 = 0;
    #CLK_PERIOD;
    
    // Test case 2: Input sample word2 (aligned)
    $display("Test case 2: Input sample word2 (aligned)");
    addr_in = 32'h00000004; // Sample address, word2
    data_in = 32'h11223344;
    word1o2 = 1;
    #CLK_PERIOD;
    
    // Check aligned output
    $display("Aligned output (rmdr=0):");
    $display("in_smpl_word1_o = 0x%h", in_smpl_word1_o);
    $display("in_smpl_word2_o = 0x%h", in_smpl_word2_o);
    $display("Expected: in_smpl_word1_o = 0xAABBCCDD");
    $display("Expected: in_smpl_word2_o = 0x11000000");
    
    // Test case 3: Weight word1 (aligned)
    $display("Test case 3: Weight word1 (aligned)");
    addr_in = 32'h00001000; // Weight address, word1
    data_in = 32'h55667788;
    word1o2 = 0;
    #CLK_PERIOD;
    
    // Test case 4: Weight word2 (aligned)
    $display("Test case 4: Weight word2 (aligned)");
    addr_in = 32'h00001004; // Weight address, word2
    data_in = 32'h99AABBCC;
    word1o2 = 1;
    #CLK_PERIOD;
    
    // Check aligned output
    $display("Aligned output (rmdr=0):");
    $display("wt_word1_o = 0x%h", wt_word1_o);
    $display("wt_word2_o = 0x%h", wt_word2_o);
    $display("Expected: wt_word1_o = 0x55667788");
    $display("Expected: wt_word2_o = 0x99000000");
    
    // Test case 5: Input sample word1 (byte offset 1)
    $display("Test case 5: Input sample word1 (byte offset 1)");
    addr_in = 32'h00000001; // Sample address, word1, offset 1
    data_in = 32'h11AAFF22;
    word1o2 = 0;
    #CLK_PERIOD;
    
    // Test case 6: Input sample word2 (byte offset 1)
    $display("Test case 6: Input sample word2 (byte offset 1)");
    addr_in = 32'h00000005; // Sample address, word2, offset 1
    data_in = 32'h66778899;
    word1o2 = 1;
    #CLK_PERIOD;
    
    // Check aligned output
    $display("Aligned output (rmdr=1):");
    $display("in_smpl_word1_o = 0x%h", in_smpl_word1_o);
    $display("in_smpl_word2_o = 0x%h", in_smpl_word2_o);
    $display("Expected: in_smpl_word1_o = 0xBBCCDD11");
    $display("Expected: in_smpl_word2_o = 0x22000000");
    
    // Test case 7: Weight word1 (byte offset 2)
    $display("Test case 7: Weight word1 (byte offset 2)");
    addr_in = 32'h00001002; // Weight address, word1, offset 2
    data_in = 32'hEE774455;
    word1o2 = 0;
    #CLK_PERIOD;
    
    // Test case 8: Weight word2 (byte offset 2)
    $display("Test case 8: Weight word2 (byte offset 2)");
    addr_in = 32'h00001006; // Weight address, word2, offset 2
    data_in = 32'h12312312;
    word1o2 = 1;
    #CLK_PERIOD;
    
    // Check aligned output
    $display("Aligned output (rmdr=2):");
    $display("wt_word1_o = 0x%h", wt_word1_o);
    $display("wt_word2_o = 0x%h", wt_word2_o);
    $display("Expected: wt_word1_o = 0x66778899");
    $display("Expected: wt_word2_o = 0xBB000000");
    
    // Finish simulation
    #100;
    $display("Simulation complete");
    $finish;
end

// Monitor changes
always @(posedge clk) begin
    $display("Time %0t: addr_in=0x%h, data_in=0x%h, word1o2=%b, rmdr=%h", 
             $time, addr_in, data_in, word1o2, dut.rmdr);
    $display("  in_smpl_word1_o=0x%h, in_smpl_word2_o=0x%h", 
             in_smpl_word1_o, in_smpl_word2_o);
    $display("  wt_word1_o=0x%h, wt_word2_o=0x%h", 
             wt_word1_o, wt_word2_o);
end

endmodule