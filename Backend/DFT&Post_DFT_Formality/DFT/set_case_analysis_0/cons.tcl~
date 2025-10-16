
####################################################################################
# Constraints
# ----------------------------------------------------------------------------
#
# 0. Design Compiler variables
#
# 1. Master Clock Definitions
#
# 2. Generated Clock Definitions
#
# 3. Clock Uncertainties
#
# 4. Clock Latencies 
#
# 5. Clock Relationships
#
# 6. #set input/output delay on ports
#
# 7. Driving cells
#
# 8. Output load

####################################################################################
           #########################################################
                  #### Section 0 : DC Variables ####
           #########################################################
#################################################################################### 

# Prevent assign statements in the generated netlist (must be applied before compile command)
set_fix_multiple_port_nets -all -buffer_constants -feedthroughs

####################################################################################
           #########################################################
                  #### Section 1 : Clock Definition ####
           #########################################################
#################################################################################### 
# 1. Master Clock Definitions 
# 2. Generated Clock Definitions
# 3. Clock Latencies
# 4. Clock Uncertainties
# 4. Clock Transitions
####################################################################################
set REF_CLK_PER 20
set UART_CLK_PER 271.297
set scan_clk_PER 10
set CLK_SETUP_SKEW 0.2
set CLK_HOLD_SKEW 0.1
set CLK_TRANS 0.05

#1. Master Clocks
create_clock -name REF_CLK -period $REF_CLK_PER [get_ports REF_CLK]
create_clock -name UART_CLK -period $UART_CLK_PER [get_ports UART_CLK]
create_clock -name scan_clk -period $scan_clk_PER [get_ports scan_clk]

#2. Generated clocks
create_generated_clock -master_clock "REF_CLK" -source [get_ports REF_CLK] -name "ALU_CLK" -divide_by 1 [get_pins I5/GATED_CLK]
create_generated_clock -master_clock "UART_CLK" -source [get_ports UART_CLK] -name "RX_CLK" -divide_by 1 [get_pins I7/o_div_clk]
create_generated_clock -master_clock "UART_CLK" -source [get_ports UART_CLK] -name "TX_CLK" -divide_by 32 [get_pins I8/o_div_clk]

set_clock_uncertainty -setup $CLK_SETUP_SKEW [get_clocks "REF_CLK UART_CLK ALU_CLK RX_CLK TX_CLK scan_clk"]
set_clock_uncertainty -hold  $CLK_HOLD_SKEW [get_clocks "REF_CLK UART_CLK ALU_CLK RX_CLK TX_CLK scan_clk"]
set_clock_transition $CLK_TRANS [get_clocks "REF_CLK UART_CLK scan_clk"]

set_dont_touch_network "REF_CLK UART_CLK ALU_CLK RX_CLK TX_CLK scan_clk"
####################################################################################
           #########################################################
             #### Section 2 : Clocks Relationship ####
           #########################################################
####################################################################################

set_clock_groups -asynchronous -group [get_clocks "REF_CLK ALU_CLK"] -group [get_clocks "UART_CLK RX_CLK TX_CLK"] -group [get_clocks "scan_clk"]

####################################################################################
           #########################################################
             #### Section 3 : set input/output delay on ports ####
           #########################################################
####################################################################################
set rx_delay  [expr 0.2*$UART_CLK_PER]
set tx_delay  [expr 0.2*$UART_CLK_PER/32]
set dft_delay  [expr 0.2*$scan_clk_PER]

set_input_delay $rx_delay -clock "RX_CLK" [get_ports UART_RX_IN]
set_input_delay $dft_delay -clock "scan_clk" [get_ports SI]
set_input_delay $dft_delay -clock "scan_clk" [get_ports SE]

set_output_delay $tx_delay -clock "TX_CLK" [get_ports UART_TX_O]
set_output_delay $rx_delay -clock "RX_CLK" [get_ports parity_error]
set_output_delay $rx_delay -clock "RX_CLK" [get_ports framing_error]
set_output_delay $dft_delay -clock "scan_clk" [get_ports SO]

####################################################################################
           #########################################################
                  #### Section 4 : Driving cells ####
           #########################################################
####################################################################################
set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M -pin Y [get_ports "UART_RX_IN SI SE"]

####################################################################################
           #########################################################
                  #### Section 5 : Output load ####
           #########################################################
####################################################################################
set_load 0.1 [all_outputs]

####################################################################################
           #########################################################
                 #### Section 6 : Operating Condition ####
           #########################################################
####################################################################################

# Define the Worst Library for Max(#setup) analysis
# Define the Best Library for Min(hold) analysis

set_operating_conditions -min_library "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" -min "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" -max_library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" -max "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c"

set_case_analysis 1 [get_port test_mode]
####################################################################################
           #########################################################
                  #### Section 7 : wireload Model ####
           #########################################################
####################################################################################


####################################################################################
           #########################################################
                  #### Section 8 : premapped cells ####
           #########################################################
####################################################################################


####################################################################################

