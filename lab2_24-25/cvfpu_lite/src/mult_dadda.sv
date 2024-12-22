module mantissa_multiplier #(
    parameter int unsigned PRECISION_BITS = 8
)(
    input  logic CLK,                             // Clock signal
    input  logic RST_n,                           // RST_n signal
    input  logic [PRECISION_BITS-1:0] mantissa_a, // Multiplicand (unsigned)
    input  logic [PRECISION_BITS-1:0] mantissa_b, // Multiplier (unsigned)
    output logic [2*PRECISION_BITS-1:0] product   // Final product
);

    localparam NUM_PARTIALS = (PRECISION_BITS + 1) / 2;

    logic signed [PRECISION_BITS:0] signed_mantissa_a;
    logic signed [PRECISION_BITS:0] signed_mantissa_b;
    logic signed [2*PRECISION_BITS-1:0] shift_partial_products [NUM_PARTIALS-1:0];
   // logic signed [2*PRECISION_BITS-1:0] adder_tree [NUM_PARTIALS:0];

  //  logic signed [2*PRECISION_BITS-1:0] sum;

    assign signed_mantissa_a = $signed({1'b0, mantissa_a});
    assign signed_mantissa_b = $signed({1'b0, mantissa_b});

    genvar i;
    generate
        for (i = 0; i < NUM_PARTIALS; i++) begin : booth_encoding
            logic [2:0] booth_bits;
            logic signed [PRECISION_BITS+1:0] temp_partial;

            assign booth_bits = (2*i+1 < PRECISION_BITS) ? 
                                {signed_mantissa_b[2*i+1], signed_mantissa_b[2*i], (2*i-1 >= 0) ? signed_mantissa_b[2*i-1] : 1'b0} : 
                                {1'b0, (2*i < PRECISION_BITS) ? signed_mantissa_b[2*i] : 1'b0, (2*i-1 >= 0) ? signed_mantissa_b[2*i-1] : 1'b0};

            assign temp_partial = (booth_bits == 3'b000 || booth_bits == 3'b111) ? 0 :
                                  (booth_bits == 3'b001 || booth_bits == 3'b010) ? signed_mantissa_a :
                                  (booth_bits == 3'b011)                        ? signed_mantissa_a << 1 :
                                  (booth_bits == 3'b100)                        ? -(signed_mantissa_a << 1) :
                                  (booth_bits == 3'b101 || booth_bits == 3'b110) ? -signed_mantissa_a :
                                  0;

            assign shift_partial_products[i] = $signed(temp_partial) <<< (2 * i);
        end
    endgenerate


   //////////dadda tree sumation///////////////////////////


function automatic logic [1:0] full_adder(input logic a, input logic b, input logic cin);
    logic cout, sum;
    begin
        cout = (cin & a) | (cin & b) | (a & b);
        sum = cin ^ a ^ b;
        full_adder = {cout, sum};
    end
endfunction


function automatic logic [1:0] half_adder(input logic a, input logic b);
    logic cout, sum;
    begin
        cout = a & b;
        sum = a ^ b;
        half_adder = {cout, sum};
    end
endfunction



logic [NUM_PARTIALS-1:0] partial_temp [2*PRECISION_BITS:0]; // Columns to hold bits of partial products
logic [NUM_PARTIALS-2:0] partial_temp_layer1 [2*PRECISION_BITS:0]; 
logic [NUM_PARTIALS-3:0] partial_temp_layer2 [2*PRECISION_BITS:0];
logic signed [2*PRECISION_BITS-1:0] partial_temp_sum; 
logic  [2*PRECISION_BITS-3:0] temp_carry;

genvar j;
generate
    // Iterate over all partial products
    for (i = 0; i < NUM_PARTIALS; i++) begin : partial_to_columns
        // Iterate over all bits of the shifted partial product
        for (j = 0; j < 2*PRECISION_BITS; j++) begin : bit_columns
            // Assign each bit of shift_partial_products[i] to the appropriate column
            assign partial_temp[j][i] = shift_partial_products[i][j];
        end
    end
endgenerate


//////////first stage //////////////////////
//////////from 4 to 3 //////////////////////



    assign partial_temp_layer1[0][0] = partial_temp[0][0];
    assign partial_temp_layer1[1][0] = partial_temp[1][0];
    assign partial_temp_layer1[2][0] = partial_temp[2][0];
    assign partial_temp_layer1[2][1] = partial_temp[2][1];
    assign partial_temp_layer1[3][0] = partial_temp[3][0];
    assign partial_temp_layer1[3][1] = partial_temp[3][1];
    assign partial_temp_layer1[4][0] = partial_temp[4][0];
    assign partial_temp_layer1[4][1] = partial_temp[4][1];
    assign partial_temp_layer1[4][2] = partial_temp[4][2];
    assign partial_temp_layer1[5][0] = partial_temp[5][0];
    assign partial_temp_layer1[5][1] = partial_temp[5][1];
    assign partial_temp_layer1[5][2] = partial_temp[5][2];


    assign {partial_temp_layer1[7][0], partial_temp_layer1[6][0]} = half_adder (partial_temp[6][0], partial_temp[6][1]);
    assign partial_temp_layer1[6][1] = partial_temp[6][2];
    assign partial_temp_layer1[6][2] = partial_temp[6][3];

    assign {partial_temp_layer1[8][0], partial_temp_layer1[7][1]} = full_adder (partial_temp[7][0], partial_temp[7][1], partial_temp[7][2]);
    assign partial_temp_layer1[7][2] = partial_temp[7][3];

    assign {partial_temp_layer1[9][0], partial_temp_layer1[8][1]} = full_adder (partial_temp[8][0], partial_temp[8][1], partial_temp[8][2]);
    assign partial_temp_layer1[8][2] = partial_temp[8][3];

    assign {partial_temp_layer1[10][0], partial_temp_layer1[9][1]} = full_adder (partial_temp[9][0], partial_temp[9][1], partial_temp[9][2]);
    assign partial_temp_layer1[9][2] = partial_temp[9][3];

    assign {partial_temp_layer1[11][0], partial_temp_layer1[10][1]} = full_adder (partial_temp[10][0], partial_temp[10][1], partial_temp[10][2]);
    assign partial_temp_layer1[10][2] = partial_temp[10][3];

    assign {partial_temp_layer1[12][0], partial_temp_layer1[11][1]} = full_adder (partial_temp[11][0], partial_temp[11][1], partial_temp[11][2]);
    assign partial_temp_layer1[11][2] = partial_temp[11][3];

    assign {partial_temp_layer1[13][0], partial_temp_layer1[12][1]} = full_adder (partial_temp[12][0], partial_temp[12][1], partial_temp[12][2]);  
    assign partial_temp_layer1[12][2] = partial_temp[12][3];

    assign {partial_temp_layer1[14][0], partial_temp_layer1[13][1]} = full_adder (partial_temp[13][0], partial_temp[13][1], partial_temp[13][2]);
    assign partial_temp_layer1[13][2] = partial_temp[13][3];

    assign {partial_temp_layer1[15][0], partial_temp_layer1[14][1]} = full_adder (partial_temp[14][0], partial_temp[14][1], partial_temp[14][2]);
    assign partial_temp_layer1[14][2] = partial_temp[14][3];

    assign {partial_temp_layer1[16][0], partial_temp_layer1[15][1]} = full_adder (partial_temp[15][0], partial_temp[15][1], partial_temp[15][2]);
    assign partial_temp_layer1[15][2] = partial_temp[15][3];



//////////second stage //////////////////////
//////////from 3 to 2 //////////////////////

    assign partial_temp_layer2[0][0] = partial_temp_layer1[0][0];
    assign partial_temp_layer2[1][0] = partial_temp_layer1[1][0];
    assign partial_temp_layer2[2][0] = partial_temp_layer1[2][0];
    assign partial_temp_layer2[2][1] = partial_temp_layer1[2][1];
    assign partial_temp_layer2[3][0] = partial_temp_layer1[3][0];
    assign partial_temp_layer2[3][1] = partial_temp_layer1[3][1];


    assign {partial_temp_layer2[5][0], partial_temp_layer2[4][0]} = half_adder (partial_temp_layer1[4][0], partial_temp_layer1[4][1]);
    assign partial_temp_layer2[4][1] = partial_temp_layer1[4][2];

    assign {partial_temp_layer2[6][0], partial_temp_layer2[5][1]} = full_adder (partial_temp_layer1[5][0], partial_temp_layer1[5][1], partial_temp_layer1[5][2]);
    assign {partial_temp_layer2[7][0], partial_temp_layer2[6][1]} = full_adder (partial_temp_layer1[6][0], partial_temp_layer1[6][1], partial_temp_layer1[6][2]);
    assign {partial_temp_layer2[8][0], partial_temp_layer2[7][1]} = full_adder (partial_temp_layer1[7][0], partial_temp_layer1[7][1], partial_temp_layer1[7][2]);
    assign {partial_temp_layer2[9][0], partial_temp_layer2[8][1]} = full_adder (partial_temp_layer1[8][0], partial_temp_layer1[8][1], partial_temp_layer1[8][2]);
    assign {partial_temp_layer2[10][0], partial_temp_layer2[9][1]} = full_adder (partial_temp_layer1[9][0], partial_temp_layer1[9][1], partial_temp_layer1[9][2]);
    assign {partial_temp_layer2[11][0], partial_temp_layer2[10][1]} = full_adder (partial_temp_layer1[10][0], partial_temp_layer1[10][1], partial_temp_layer1[10][2]);
    assign {partial_temp_layer2[12][0], partial_temp_layer2[11][1]} = full_adder (partial_temp_layer1[11][0], partial_temp_layer1[11][1], partial_temp_layer1[11][2]);
    assign {partial_temp_layer2[13][0], partial_temp_layer2[12][1]} = full_adder (partial_temp_layer1[12][0], partial_temp_layer1[12][1], partial_temp_layer1[12][2]);
    assign {partial_temp_layer2[14][0], partial_temp_layer2[13][1]} = full_adder (partial_temp_layer1[13][0], partial_temp_layer1[13][1], partial_temp_layer1[13][2]);
    assign {partial_temp_layer2[15][0], partial_temp_layer2[14][1]} = full_adder (partial_temp_layer1[14][0], partial_temp_layer1[14][1], partial_temp_layer1[14][2]);
    assign {partial_temp_layer2[16][0], partial_temp_layer2[15][1]} = full_adder (partial_temp_layer1[15][0], partial_temp_layer1[15][1], partial_temp_layer1[15][2]);



//////////final stage //////////////////////
//////////from 2 to 1 //////////////////////

    assign partial_temp_sum[0] = partial_temp_layer2[0][0];
    assign partial_temp_sum[1] = partial_temp_layer2[1][0];

    assign {temp_carry[0], partial_temp_sum[2]} = half_adder (partial_temp_layer2[2][0], partial_temp_layer2[2][1]);
    assign {temp_carry[1], partial_temp_sum[3]} = full_adder (partial_temp_layer2[3][0], partial_temp_layer2[3][1], temp_carry[0]);
    assign {temp_carry[2], partial_temp_sum[4]} = full_adder (partial_temp_layer2[4][0], partial_temp_layer2[4][1], temp_carry[1]);
    assign {temp_carry[3], partial_temp_sum[5]} = full_adder (partial_temp_layer2[5][0], partial_temp_layer2[5][1], temp_carry[2]);
    assign {temp_carry[4], partial_temp_sum[6]} = full_adder (partial_temp_layer2[6][0], partial_temp_layer2[6][1], temp_carry[3]);
    assign {temp_carry[5], partial_temp_sum[7]} = full_adder (partial_temp_layer2[7][0], partial_temp_layer2[7][1], temp_carry[4]);
    assign {temp_carry[6], partial_temp_sum[8]} = full_adder (partial_temp_layer2[8][0], partial_temp_layer2[8][1], temp_carry[5]);
    assign {temp_carry[7], partial_temp_sum[9]} = full_adder (partial_temp_layer2[9][0], partial_temp_layer2[9][1], temp_carry[6]);
    assign {temp_carry[8], partial_temp_sum[10]} = full_adder (partial_temp_layer2[10][0], partial_temp_layer2[10][1], temp_carry[7]);
    assign {temp_carry[9], partial_temp_sum[11]} = full_adder (partial_temp_layer2[11][0], partial_temp_layer2[11][1], temp_carry[8]);
    assign {temp_carry[10], partial_temp_sum[12]} = full_adder (partial_temp_layer2[12][0], partial_temp_layer2[12][1], temp_carry[9]);
    assign {temp_carry[11], partial_temp_sum[13]} = full_adder (partial_temp_layer2[13][0], partial_temp_layer2[13][1], temp_carry[10]);
    assign {temp_carry[12], partial_temp_sum[14]} = full_adder (partial_temp_layer2[14][0], partial_temp_layer2[14][1], temp_carry[11]);
    assign {temp_carry[13], partial_temp_sum[15]} = full_adder (partial_temp_layer2[15][0], partial_temp_layer2[15][1], temp_carry[12]);



    assign product = partial_temp_sum;


endmodule
