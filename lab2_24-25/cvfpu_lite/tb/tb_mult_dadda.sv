module tb_mantissa_multiplier_dadda;

    // Parameters
    localparam PRECISION_BITS = 8;

    // Signals
    logic CLK;
    logic RST_n;
    logic [PRECISION_BITS-1:0] mantissa_a;
    logic [PRECISION_BITS-1:0] mantissa_b;
    logic [2*PRECISION_BITS-1:0] product;

    // DUT instantiation
    mantissa_multiplier #(.PRECISION_BITS(PRECISION_BITS)) dut (
        .CLK(CLK),
        .RST_n(RST_n),
        .mantissa_a(mantissa_a),
        .mantissa_b(mantissa_b),
        .product(product)
            );

    // Clock generation
    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK; // 100 MHz clock
    end

    // Test sequence
    initial begin
        // Initialize
        RST_n = 1;
        mantissa_a = 0;
        mantissa_b = 0;
        #20 RST_n = 0;

        // Test Case 1
        mantissa_a = 8'd127;
        mantissa_b = 8'd127;
        #20;
        $display("TC1: 127 * 127 = %0d, Product = %0d", 16129, product);

        // Test Case 2
        mantissa_a = 8'd127;
        mantissa_b = 8'd128;
        #20;
        $display("TC2: 127 * 128 = %0d, Product = %0d", 16256, product);

        // Test Case 3
        mantissa_a = 8'd127;
        mantissa_b = 8'd100;
        #20;
        $display("TC3: 127 * 100 = %0d, Product = %0d", 12700, product);

        // Test Case 4
        mantissa_a = 8'd8;
        mantissa_b = 8'd4;
        #20;
        $display("TC4: 8 * 4 = %0d, Product = %0d", 32, product);

        // Test Case 5
        mantissa_a = 8'd10;
        mantissa_b = 8'd4;
        #20;
        $display("TC5: 10 * 4 = %0d, Product = %0d", 40, product);

        // Test Case 6
        mantissa_a = 8'd9;
        mantissa_b = 8'd5;
        #20;
        $display("TC6: 9 * 5 = %0d, Product = %0d", 45, product); 

            // Test Case 7
        mantissa_a = 8'd8;
        mantissa_b = 8'd6;
        #20;
        $display("TC7: 8 * 6 = %0d, Product = %0d", 48, product);

        // Test Case 8
        mantissa_a = 8'd99;
        mantissa_b = 8'd9;
        #20;
        $display("TC8: 99 * 9 = %0d, Product = %0d", 891, product);

        // Test Case 9
        mantissa_a = 8'd105;
        mantissa_b = 8'd7;
        #20;
        $display("TC9: 105 * 7 = %0d, Product = %0d", 735, product);         

        // End simulation
        #100;
        $finish;
    end

endmodule
