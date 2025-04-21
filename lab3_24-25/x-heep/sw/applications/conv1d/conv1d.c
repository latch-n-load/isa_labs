#include <stdint.h>
#include <limits.h>
#include "conv_accel.h"
#include "conv1d.h"
#include "dma_sdk.h"
#include "gr_heep.h"
#include "data.h" // for PAD, STRIDE, KERNEL_LEN


void conv1d_sw(const int8_t * const input_data, const int8_t * const filter, int32_t *output_data, const uint32_t input_len, const uint32_t input_ch, const uint32_t output_ch)
{
    // Calculate the length of the input data after padding
    uint32_t padded_input_len = input_len + 2 * PAD;

    // Calculate the length of the output data
    uint32_t output_len = ((padded_input_len - KERNEL_LEN) / STRIDE) + 1;

    // Loop over each output channel (output_ch times)
    for (uint32_t m = 0; m < output_ch; m++) {
        // Loop over each output position
        for (uint32_t o = 0; o < output_len; o++) {
            int32_t accumulated_output = 0;

            // Loop over each input channel
            for (uint32_t n = 0; n < input_ch; n++) {
                // Compute the starting index in the input data for this convolution window
                int32_t input_start = o * STRIDE - PAD;

                int32_t sum = 0;

                // Loop over the kernel elements
                for (uint32_t k_idx = 0; k_idx < KERNEL_LEN; k_idx++) {
                    int32_t input_index = input_start + k_idx;
                    int8_t input_value;

                    // Handle padding: if the input index is outside the valid range, use zero
                    if (input_index < 0 || input_index >= (int32_t)input_len) {
                        // Input value is zero due to padding
                        input_value = 0;
                    } else {
                        // Access the input data using the mem2d macro
                        input_value = mem2d(input_data, input_len, n, input_index);
                    }

                    // Access the filter coefficient using the mem3d macro
                    int8_t filter_value = mem3d(filter, input_ch, KERNEL_LEN, m, n, k_idx);

                    // Multiply and accumulate
                    sum += input_value * filter_value;
                }

                // Accumulate the sum from all input channels
                accumulated_output += sum;
            }

            // Store the accumulated result in the output data array
            // The output data is organized in row-major order: output_data[m][o] = output_data[m * output_len + o]
            output_data[m * output_len + o] = accumulated_output;
        }
    }
}

void conv1d_hw(const int8_t * const in_data, const int8_t * const filter, int32_t *output_data, const uint32_t input_len, const uint32_t input_ch, const uint32_t output_ch) {
    int8_t A_transp[input_len*input_ch];
    int8_t F_transp[KERNEL_LEN*input_ch];
    // Transpose input matrix
    for (uint32_t i = 0; i < input_len; ++i){
        for (uint32_t j = 0; j < input_ch; ++j) {
            A_transp[j+i*input_ch] = mem2d(in_data,input_len,j,i);
        }
    }
    uint32_t len_tile = (512 - (KERNEL_LEN*input_ch))/input_ch;
    uint32_t N_tiles = input_len/(len_tile - KERNEL_LEN + 1);
    uint32_t last_tile_len = input_len%(len_tile - KERNEL_LEN + 1);
    uint32_t CNT1 = input_ch/4;
    uint32_t CNT2 = (KERNEL_LEN*input_ch/4) - 1;
    uint32_t CNT3 = (len_tile - KERNEL_LEN)*(input_ch/4);
    uint32_t CNT4 = 64 - (KERNEL_LEN*input_ch/4);
    conv_accel_configure(CNT1,CNT2,CNT3,CNT4);
    // Tiling for output channels
    for (uint32_t o = 0; o < output_ch; o++)
    {
        // Transpose current filter matrix
        for (uint32_t i = 0; i < KERNEL_LEN; ++i){
            for (uint32_t j = 0; j < input_ch; ++j) {
                F_transp[j+i*input_ch] = mem3d(filter,input_ch,KERNEL_LEN,o,j,i);
            }
        }

        // Copy filter chunk to accelerator memory
        dma_copy((uint32_t) (CONV1D_ACCEL_START_ADDRESS + len_tile*(input_ch/4)),(uint32_t) F_transp,KERNEL_LEN,0,DMA_DATA_TYPE_WORD,DMA_DATA_TYPE_WORD,0);
        //dma_copy_to_addr((uint32_t) (CONV1D_ACCEL_START_ADDRESS + len_tile*(input_ch/4)),(uint32_t) F_transp,KERNEL_LEN,0);
        
        // Tiling for input data
        for(uint32_t t = 0; t <= N_tiles; t++)
        {
        if (t = N_tiles){
            //special case for last tile
            // copy input chunk to accelerator memory
            dma_copy((uint32_t) (CONV1D_ACCEL_START_ADDRESS),(uint32_t) &A_transp[t*(len_tile-KERNEL_LEN+1)*input_ch],last_tile_len,0,DMA_DATA_TYPE_WORD,DMA_DATA_TYPE_WORD,0);
            //dma_copy_to_addr((uint32_t) (CONV1D_ACCEL_START_ADDRESS),(uint32_t) &A_transp[t*(len_tile-KERNEL_LEN+1)*input_ch],last_tile_len,0);
            conv_accel_start();
            conv_accel_wait();
            // copy output chunk to output array
            dma_copy((uint32_t) &output_data[t*(len_tile-KERNEL_LEN+1)+o*(input_len-KERNEL_LEN+1)],(uint32_t) (CONV1D_ACCEL_START_ADDRESS),(last_tile_len-KERNEL_LEN+1),0,DMA_DATA_TYPE_WORD,DMA_DATA_TYPE_WORD,0);
            //dma_copy_to_addr((uint32_t) &output_data[t*(len_tile-KERNEL_LEN+1)+o*(input_len-KERNEL_LEN+1)],(uint32_t) (CONV1D_ACCEL_START_ADDRESS),(last_tile_len-KERNEL_LEN+1),0);
        }
        else{
            // copy input chunk to accelerator memory
            dma_copy((uint32_t) (CONV1D_ACCEL_START_ADDRESS),(uint32_t) &A_transp[t*(len_tile-KERNEL_LEN+1)*input_ch],len_tile,0,DMA_DATA_TYPE_WORD,DMA_DATA_TYPE_WORD,0);
            //dma_copy_to_addr((uint32_t) (CONV1D_ACCEL_START_ADDRESS),(uint32_t) &A_transp[t*(len_tile-KERNEL_LEN+1)*input_ch],len_tile,0);
            conv_accel_start();
            conv_accel_wait();
            // copy input chunk to accelerator memory
            dma_copy((uint32_t) &output_data[t*(len_tile-KERNEL_LEN+1)+o*(input_len-KERNEL_LEN+1)],(uint32_t) (CONV1D_ACCEL_START_ADDRESS),(len_tile-KERNEL_LEN+1),0,DMA_DATA_TYPE_WORD,DMA_DATA_TYPE_WORD,0);
            //dma_copy_to_addr((uint32_t) &output_data[t*(len_tile-KERNEL_LEN+1)+o*(input_len-KERNEL_LEN+1)],(uint32_t) (CONV1D_ACCEL_START_ADDRESS),(len_tile-KERNEL_LEN+1),0);
        }
        }
    }
    
    return;
}