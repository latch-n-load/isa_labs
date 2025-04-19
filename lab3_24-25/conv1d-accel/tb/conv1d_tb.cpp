// Copyright 2024 Politecnico di Torino.
// Copyright and related rights are licensed under the Solderpad Hardware
// License, Version 2.0 (the "License"); you may not use this file except in
// compliance with the License. You may obtain a copy of the License at
// http://solderpad.org/licenses/SHL-2.0. Unless required by applicable law
// or agreed to in writing, software, hardware and materials distributed under
// this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
// CONDITIONS OF ANY KIND, either express or implied. See the License for the
// specific language governing permissions and limitations under the License.
//
// File: conv1d.cpp
// Author(s):
//   Luigi Giuffrida
// Date: 08/11/2024
// Description: TB for the OBI CONV1D accelerator

#include <iostream>
#include <getopt.h>
#include <random>
#include <time.h>

// Verilator libraries
#include <verilated.h>
#include <verilated_fst_c.h>

// DUT header
#include "Vconv1d_tb_wrapper.h"
#include "conv1d_control_reg.h"

// Testbench components
#include "tb_macros.hh"
#include "tb_components.hh"

// Test data
#include "data.h"

// Defines
// -------
#define FST_FILENAME "logs/waves.fst"
#define END_OF_RESET_TIME 5
#define MAX_SIM_CYCLES 2e6
#define MAX_SIM_TIME (MAX_SIM_CYCLES * 2)
#define WATCHDOG_TIMEOUT 500 // cycles to wait for a program step to complete
#define END_OF_TEST_TIMEOUT 10 // cycles between done assertion and simulation end

// edit-aa
#define IN_TILE_SIZE 8 // samples per channel used at a time 
// edit-aa

// Generate clock and reset
void clkGen(Vconv1d_tb_wrapper *dut);
void rstDut(Vconv1d_tb_wrapper *dut, vluint64_t sim_time);

// Generate OBI transactions
ObiReqTx *genObiWriteReqTx(const vluint32_t addr_offs, const vluint32_t wdata, vluint8_t be);
ObiReqTx *genObiReadReqTx(const vluint32_t addr_offs);
RegReqTx *genRegWriteReqTx(const vluint32_t addr_offs, const vluint32_t wdata, vluint8_t wstrb);
RegReqTx *genRegReadReqTx(const vluint32_t addr_offs);

// Run a number of cycles
void runCycles(unsigned int ncycles, Vconv1d_tb_wrapper *dut, uint8_t gen_waves, VerilatedFstC *trace);

// Global variables
vluint64_t sim_cycles = 0;
TbLogger logger;    // testbench logger

int main(int argc, char *argv[])
{
    // Define command-line options
    const option longopts[] = {
        {"log_level", required_argument, NULL, 'l'},
        {"gen_waves", required_argument, NULL, 'w'},
        {"seed", required_argument, NULL, 's'},
        {NULL, 0, NULL, 0}
    };

    // Process command-line options
    // ----------------------------
    int opt; // current option
    int prg_seed = time(NULL);
    bool gen_waves = true;
    while ((opt = getopt_long(argc, argv, "l:w:", longopts, NULL)) >= 0)
    {
        switch (opt)
        {
        case 'l': // set the log level
            logger.setLogLvl(optarg);
            TB_CONFIG("Log level set to %s", optarg);
            break;
        case 'w': // generate waves
            if (!strcmp(optarg, "true")) {
                gen_waves = 1;
                TB_CONFIG("Waves enabled");
            }
            else {
                gen_waves = 0;
                TB_CONFIG("Waves disabled");
            }
            break;
        case 's': // set the seed
            prg_seed = atoi(optarg);
            TB_CONFIG("Seed set to %d", prg_seed);
            break;
        default:
            TB_ERR("ERROR: unrecognised option %c.\n", opt);
            exit(EXIT_FAILURE);
        }
    }

    // Create Verilator simulation context
    VerilatedContext *cntx = new VerilatedContext;

    // Pass simulation context to the logger
    logger.setSimContext(cntx);

    if (gen_waves)
    {
        Verilated::mkdir("logs");
        cntx->traceEverOn(true);
    }

    // Instantiate DUT
    Vconv1d_tb_wrapper *dut = new Vconv1d_tb_wrapper(cntx);

    // Set the file to store the waveforms in
    VerilatedFstC *trace = NULL;
    if (gen_waves)
    {
        trace = new VerilatedFstC;
        dut->trace(trace, 10);
        trace->open(FST_FILENAME);
    }

    // TB components
    Drv *drv = new Drv(dut);
    Scb *scb = new Scb();
    ReqMonitor *reqMon = new ReqMonitor(dut, scb);
    RspMonitor *rspMon = new RspMonitor(dut, scb);

    // Initialize PRG
    srand(prg_seed);

    // Simulation program
    // ------------------
    // TODO: Define simulation program variables
    ObiReqTx *obi_req = NULL;
    vluint32_t obi_rdata = 0;
    uint32_t obi_data = 0;
    uint32_t obi_addr = 0;
    unsigned int data_size = 0;
    bool obi_accepted = 0;

    RegReqTx *reg_req = NULL;
    vluint32_t reg_rdata = 0;
    bool reg_accepted = 0;

    bool irq_received = 0;

    bool end_of_test = false;
    unsigned int exit_timer = 0;
    unsigned int watchdog = 0;
    unsigned int prev_step_cnt = 0;
    unsigned int step_cnt = 0;
    
    //edit-aa
    unsigned int a_i = 0;
    unsigned int a_i_o = 0;
    unsigned int f_i = 0;
    unsigned int r_i = 0;
    uint32_t reg_addr = 0;

    // config reg control word
    uint32_t reg_wdata = 0;
    bool conv1d_start = 0;
    uint16_t kernel_start_addr = IN_TILE_SIZE*INPUT_CH;
    uint16_t out_smpl_start_addr = 0x1C0;

    // edit-aa

    TB_LOG(LOG_LOW, "Starting simulation...");
    while (!cntx->gotFinish() && cntx->time() < MAX_SIM_TIME)
    {   
        // wyl_cnt += 0x1;
        // std::cout << "\n wyl_cnt = " << wyl_cnt;
        // Generate clock and reset
        rstDut(dut, cntx->time());
        clkGen(dut);

        // Evaluate simulation step
        dut->eval();

        if (dut->clk_i == 1 && cntx->time() > END_OF_RESET_TIME)
        {
            
            switch (step_cnt)
            {
            // Write input matrix A to accelerator private memory
            case 0:
                if (!obi_accepted) {
                    obi_data = *((uint32_t *)(&A[a_i])); // reads 32-b from A
                    TB_LOG(LOG_HIGH, "Writing '%x' to address '%x'", obi_data, obi_addr);
                    obi_req = genObiWriteReqTx(obi_addr, obi_data, 0xf); // sends 32-b to conv1d
                    break;
                }
                obi_accepted = false;
                // Push expected data to the scoreboard checker queue
                // When a read request is performed, the expected data is compared with the read data
                scb->scheduleObiCheck(obi_data);
                // Prepare next data element
                obi_addr += 0x4;
                data_size += 0x4;
                // edit-aa
                a_i += 0x4;
                // std::cout << "a_i = " << a_i << "\n";
                if (data_size == (IN_TILE_SIZE*INPUT_CH)) {
                    step_cnt++; // exit after tile is exhausted
                }
                if ((a_i % IN_TILE_SIZE) == (a_i_o % IN_TILE_SIZE)) {
                    a_i = a_i + (INPUT_LEN - IN_TILE_SIZE);
                }
                // if (data_size == A_SIZE) step_cnt++; // TODO: change exit condition with actual test data size
                // edit-aa
                break;

            // Wait some cycles
            case 1 ... 3:
                // std::cout << "\n step_cnt = " << step_cnt;
                obi_addr = 0;
                // a_i = 0;
                data_size = 0;
                step_cnt ++;
                // step_cnt += 0x2;
                break;

            // Read back stored data
            case 4:
                // std::cout << "\n step_cnt = " << step_cnt;
                if (!obi_accepted) {
                    TB_LOG(LOG_HIGH, "Reading data from address '%x'", obi_addr);
                    obi_req = genObiReadReqTx(obi_addr); // this will trigger the check on the written data in step 0
                    break;
                }
                obi_accepted = false;
                obi_addr += 0x4;
                data_size += 0x4;
                // edit-aa
                // if (data_size == A_SIZE) step_cnt++; // TODO: change exit condition with actual test data size
                if (data_size == (IN_TILE_SIZE*INPUT_CH)) {
                    step_cnt++;
                    data_size = 0;
                    // index = 0;
                }
                // edit-aa
                break;

            // TODO: add the missing steps (copy filter elements, start computation, etc.)
            // edit-aa
            // Write filter kernels to conv1d sram
            case 5:
                if ((r_i % R_COLS) == 0) {         
                    if (!obi_accepted) {
                        obi_data = *((uint32_t *)(&F[f_i])); // reads 32-b from F
                        TB_LOG(LOG_HIGH, "Writing '%x' to address '%x'", obi_data, obi_addr);
                        obi_req = genObiWriteReqTx(obi_addr, obi_data, 0xf); // sends 32-b to conv1d
                        break;
                    }
                    obi_accepted = false;
                    // Push expected data to the scoreboard checker queue
                    // When a read request is performed, the expected data is compared with the read data
                    scb->scheduleObiCheck(obi_data);
                    // Prepare next data element
                    obi_addr += 0x4;
                    data_size += 0x4;
                    // edit-aa
                    // std::cout << "a_i " << a_i << "|a_i_o " << a_i_o << "|f_i " << f_i << "|r_i " << r_i << "\n";
                    if (data_size == (KERNEL_LEN*INPUT_CH)) step_cnt++;
                    // if (data_size == (KERNEL_LEN*INPUT_CH)) step_cnt += 4;
                    // edit-aa
                    
                    f_i += 0x4;
                    std::cout << "a_i " << a_i << "|a_i_o " << a_i_o << "|f_i " << f_i << "|r_i " << r_i << "\n";
                    break;
                }
                
                // Wait some cycles
                case 6 ... 8:
                    // std::cout << "\n step_cnt = " << step_cnt;
                    obi_addr = kernel_start_addr;
                    // index = 0;
                    data_size = 0;
                    step_cnt++;
                    break;
                
                // Check if the filter kernels written are correct
                case 9:
                    if (!obi_accepted) {
                        TB_LOG(LOG_HIGH, "Reading data from address '%x'", obi_addr);
                        obi_req = genObiReadReqTx(obi_addr); // this will trigger the check on the written data in step 5
                        break;
                    }
                    obi_accepted = false;
                    obi_addr += 0x4;
                    data_size += 0x4;
                    // std::cout << "\n Matrix Index = " << index;
                    if (data_size == (KERNEL_LEN*INPUT_CH)) step_cnt++;
                    break;

                case 10:
                    if (!reg_accepted) {
                        // create config_reg control word
                        reg_addr = 0x0;
                        conv1d_start = true;
                        reg_wdata = conv1d_start; // START 1-b (0:0)
                        reg_wdata |= ((IN_TILE_SIZE & 0x1F) << 1); // in_tile_size 5-b (5:1)
                        reg_wdata |= ((INPUT_CH & 0x1F) << 6); // number of in_ch 5-b (10:6)
                        reg_wdata |= ((KERNEL_LEN & 0xF) << 11); // kernel_len 4-b (14:11)
                        reg_wdata |= (((kernel_start_addr >> 2) & 0x7F) << 15); // kernel_start_add 7-b (21:15)
                        reg_wdata |= (((out_smpl_start_addr >> 2) & 0x7F) << 22); // out_smpl_start_add 7-b (28:22)
                                            
                        TB_LOG(LOG_HIGH, "========================= Control Register Write =========================");
                        TB_LOG(LOG_HIGH, "Writing '%x' to Reg at address '%x'", reg_wdata, reg_addr); // Config_reg @ 0x0
                        reg_req = genRegWriteReqTx(reg_addr, reg_wdata, 0xf); // sends 32-b to conv1d config_reg
                        break;
                    }
                        scb->scheduleObiCheck(R[r_i]);
                        reg_accepted = false;
                        // reg_addr += 0x4;
                        r_i ++;
                        step_cnt ++;
                        break;

                    case 11:
                    if (!reg_accepted) {
                            // create config_reg control word
                            reg_addr = 0x0;
                            conv1d_start = false;
                            reg_wdata = conv1d_start; // START 1-b (0:0)
                            reg_wdata |= ((IN_TILE_SIZE & 0x1F) << 1); // in_tile_size 5-b (5:1)
                            reg_wdata |= ((INPUT_CH & 0x1F) << 6); // number of in_ch 5-b (10:6)
                            reg_wdata |= ((KERNEL_LEN & 0xF) << 11); // kernel_len 4-b (14:11)
                            reg_wdata |= (((kernel_start_addr >> 2) & 0x7F) << 15); // kernel_start_add 7-b (21:15)
                            reg_wdata |= (((out_smpl_start_addr >> 2) & 0x7F) << 22); // out_smpl_start_add 7-b (28:22)
                                                
                            TB_LOG(LOG_HIGH, "========================= Control Register Write =========================");
                            TB_LOG(LOG_HIGH, "Writing '%x' to Reg at address '%x'", reg_wdata, reg_addr); // Config_reg @ 0x0
                            reg_req = genRegWriteReqTx(reg_addr, reg_wdata, 0xf); // sends 32-b to conv1d config_reg
                            break;
                        }
                            reg_accepted = false;
                            conv1d_start = false;
                            step_cnt ++;
                            break;
                    
                case 12:
                    if (irq_received) {

                        obi_addr = out_smpl_start_addr;
                        step_cnt++;  // Proceed to next state (e.g., read results)
                        break;
                    }

                case 13: 
                    if (!obi_accepted) {
                        TB_LOG(LOG_HIGH, "Reading data from address '%x'", obi_addr);
                        obi_req = genObiReadReqTx(obi_addr);
                        break;
                    }
                    obi_accepted = false;
                    step_cnt = 0;
                    obi_addr = 0;
                    data_size = 0;
                    a_i_o += STRIDE;
                    a_i = 0 + a_i_o;
                     
                    if (((r_i % R_COLS) == 0) && (r_i != 0)) {
                        a_i_o = 0;
                        a_i = 0;
                    }
                    std::cout << "a_i " << a_i << "|a_i_o " << a_i_o << "|f_i " << f_i << "|r_i " << r_i << "\n";
                    if (r_i == (R_ROWS * R_COLS)) end_of_test = true;

                    break;
                    
          
            default:
                // Set simulation exit flag
                end_of_test = true;
                break;
            }
            
            // Drive DUT inputs
            drv->drive(obi_req, reg_req);
            delete obi_req;
            delete reg_req;
            obi_req = NULL;
            reg_req = NULL;

            // Update input signals
            dut->eval();

            // Monitor DUT signals
            reqMon->monitor();
            rspMon->monitor();
            
            irq_received = rspMon->irq();
            obi_accepted = reqMon->acceptedObi();
            reg_accepted = reqMon->acceptedReg();

            // Get register data (to be used in the test program above)
            if (reg_accepted) {
                reg_rdata = rspMon->getRegData();
            }
            if (rspMon->isDataReadyObi()) obi_rdata = rspMon->getObiData();

            // Trigger scheduled checks
            if (scb->checkData() != 0) end_of_test = true;

            // Check for exit conditions
            if (prev_step_cnt != step_cnt) watchdog = 0;
            else watchdog++;
            if (watchdog > WATCHDOG_TIMEOUT) {
                TB_WARN("Watchdog timeout reached: terminating simulation.");
                scb->notifyError();
                break;
            }
            prev_step_cnt = step_cnt;
            if (end_of_test)
            {
                if (exit_timer++ == END_OF_TEST_TIMEOUT) {
                    TB_LOG(LOG_MEDIUM, "End of simulation reached: terminating.");
                    break;
                }
            }
        }

        // Dump waveforms and advance simulation time
        if (gen_waves) trace->dump(cntx->time());
        if (dut->clk_i == 1) sim_cycles++;
        cntx->timeInc(1);
    }

    // Simulation complete
    dut->final();

    // Print simulation summary
    if (scb->getErrNum() > 0)
    {
        TB_ERR("CHECKS FAILED > errors: %u/%u", scb->getErrNum(), scb->getTxNum());
        if (gen_waves) trace->close();
        exit(EXIT_SUCCESS);
    }
    else if (!scb->isDone())
    {
        TB_ERR("CHECKS PENDING > errors: %u/%u", scb->getErrNum(), scb->getTxNum());
        if (gen_waves) trace->close();
        exit(EXIT_SUCCESS);
    }
    TB_SUCCESS(LOG_LOW, "CHECKS PASSED > errors: %u (checked %u transactions)", scb->getErrNum(), scb->getTxNum());

    // Clean up and exit
    if (gen_waves) trace->close();
    delete dut;
    delete cntx;
    delete obi_req;
    delete reg_req;

    return 0;
}

void clkGen(Vconv1d_tb_wrapper *dut)
{
    dut->clk_i ^= 1;
}

void rstDut(Vconv1d_tb_wrapper *dut, vluint64_t sim_time)
{
    dut->rst_ni = 1;
    if (sim_time > 1 && sim_time < END_OF_RESET_TIME)
    {
        dut->rst_ni = 0;
    }
}

void runCycles(unsigned int ncycles, Vconv1d_tb_wrapper *dut, uint8_t gen_waves, VerilatedFstC *trace)
{
    VerilatedContext *cntx = dut->contextp();
    for (unsigned int i = 0; i < (2 * ncycles); i++)
    {
        // Generate clock
        clkGen(dut);

        // Evaluate the DUT
        dut->eval();

        // Save waveforms
        if (gen_waves)
            trace->dump(cntx->time());
        if (dut->clk_i == 1)
            sim_cycles++;
        cntx->timeInc(1);
    }
}

// Issue write OBI transaction
ObiReqTx *genObiWriteReqTx(const vluint32_t addr_offs, const vluint32_t wdata, vluint8_t be)
{
    ObiReqTx *req = new ObiReqTx;

    // OBI write request
    req->obi_req.req = 1;
    req->obi_req.we = 1;
    req->obi_req.be = be;
    req->obi_req.addr = addr_offs;
    req->obi_req.wdata = wdata;

    return req;
}

// Issue read OBI transaction
ObiReqTx *genObiReadReqTx(const vluint32_t addr_offs)
{
    ObiReqTx *req = new ObiReqTx;

    // OBI read request
    req->obi_req.req = 1;
    req->obi_req.we = 0;
    req->obi_req.be = 0xf;
    req->obi_req.addr = addr_offs;
    req->obi_req.wdata = 0;

    return req;
}

// Issue write register interface transaction
// edit-aa
// RegReqTx is the return type
// edit-aa
RegReqTx *genRegWriteReqTx(const vluint32_t addr_offs, const vluint32_t wdata, vluint8_t wstrb)
{
    RegReqTx *req = new RegReqTx;

    // OBI write request
    req->reg_req.valid = 1;
    req->reg_req.write = 1;
    req->reg_req.wstrb = wstrb;
    req->reg_req.addr = addr_offs;
    req->reg_req.wdata = wdata;

    return req;
}

// Issue read register interface transaction
RegReqTx *genRegReadReqTx(const vluint32_t addr_offs)
{
    RegReqTx *req = new RegReqTx;

    // OBI read request
    req->reg_req.valid = 1;
    req->reg_req.write = 0;
    req->reg_req.wstrb = 0xf;
    req->reg_req.addr = addr_offs;
    req->reg_req.wdata = 0;

    return req;
}
