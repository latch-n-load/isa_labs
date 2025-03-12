#ifndef CONV_ACCEL_HH_
#define CONV_ACCEL_HH_

#include <stdint.h>

/**
 * @brief Initialize the accelerator.
 * 
 */
void conv_accel_init();

/**
 * @brief Writes in configuration registers. CNT1 = numbers of input channels / 4, 
                                             CNT2 = (weight lenght * number of input channels / 4) - 1
                                             CNT3 = (input lenght - weight lenght) * (number of input channels / 4)
                                             CNT4 = 64 - (weight lenght * number of input channels / 4)
 * 
 */
void conv_accel_configure(uint32_t CNT1,uint32_t CNT2,uint32_t CNT3,uint32_t CNT4);

/**
 * @brief Trigger the start of processing.
 * 
 */
void conv_accel_start();

/**
 * @brief Wait for the accelerator to complete execution.
 * 
 */
void conv_accel_wait();

#endif /* CONV_ACCEL_HH_ */
