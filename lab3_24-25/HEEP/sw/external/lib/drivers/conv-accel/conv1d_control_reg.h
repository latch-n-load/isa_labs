// Generated register defines for conv1d_control

// Copyright information found in source file:
// Copyright 2024 Politecnico di Torino.Copyright and related rights are licensed under the Solderpad Hardware

// Licensing information found in source file:
// licensed under the Solderpad Hardware

#ifndef _CONV1D_CONTROL_REG_DEFS_
#define _CONV1D_CONTROL_REG_DEFS_

#ifdef __cplusplus
extern "C" {
#endif
// Register width
#define CONV1D_CONTROL_PARAM_REG_WIDTH 32

// Accelerator main control and status register
#define CONV1D_CONTROL_CONTROL_REG_OFFSET 0x0
#define CONV1D_CONTROL_CONTROL_START_BIT 0

// Accelerator status register
#define CONV1D_CONTROL_STATUS_REG_OFFSET 0x4
#define CONV1D_CONTROL_STATUS_RUNNING_BIT 0
#define CONV1D_CONTROL_STATUS_DONE_BIT 1

// Accelerator counter values register
#define CONV1D_CONTROL_CONFIGURATION_REG_OFFSET 0x8
#define CONV1D_CONTROL_CONFIGURATION_CNT4_MASK 0x3f
#define CONV1D_CONTROL_CONFIGURATION_CNT4_OFFSET 0
#define CONV1D_CONTROL_CONFIGURATION_CNT4_FIELD \
  ((bitfield_field32_t) { .mask = CONV1D_CONTROL_CONFIGURATION_CNT4_MASK, .index = CONV1D_CONTROL_CONFIGURATION_CNT4_OFFSET })
#define CONV1D_CONTROL_CONFIGURATION_CNT3_MASK 0x7f
#define CONV1D_CONTROL_CONFIGURATION_CNT3_OFFSET 6
#define CONV1D_CONTROL_CONFIGURATION_CNT3_FIELD \
  ((bitfield_field32_t) { .mask = CONV1D_CONTROL_CONFIGURATION_CNT3_MASK, .index = CONV1D_CONTROL_CONFIGURATION_CNT3_OFFSET })
#define CONV1D_CONTROL_CONFIGURATION_CNT2_MASK 0x7f
#define CONV1D_CONTROL_CONFIGURATION_CNT2_OFFSET 13
#define CONV1D_CONTROL_CONFIGURATION_CNT2_FIELD \
  ((bitfield_field32_t) { .mask = CONV1D_CONTROL_CONFIGURATION_CNT2_MASK, .index = CONV1D_CONTROL_CONFIGURATION_CNT2_OFFSET })
#define CONV1D_CONTROL_CONFIGURATION_CNT1_MASK 0x7f
#define CONV1D_CONTROL_CONFIGURATION_CNT1_OFFSET 20
#define CONV1D_CONTROL_CONFIGURATION_CNT1_FIELD \
  ((bitfield_field32_t) { .mask = CONV1D_CONTROL_CONFIGURATION_CNT1_MASK, .index = CONV1D_CONTROL_CONFIGURATION_CNT1_OFFSET })

#ifdef __cplusplus
}  // extern "C"
#endif
#endif  // _CONV1D_CONTROL_REG_DEFS_
// End generated register defines for conv1d_control
