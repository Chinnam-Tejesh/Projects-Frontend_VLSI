/*
################################################################################
# -PARENT NAME: None
# -MODULE NAME: PISRAM_Tb.sv
# -FILE CREATED: 8-Oct-2026
# -FILE REVISED [DATE]: see commit history
# -DESCRIPTION: Parallel Interface SRAM Testbench
#
################################################################################
# Notes
# -This testbench is following block coverage
# -The TBC_x stands for Test Block Code X (for block coverage verification)
#
# -TBC1: reset condition test case
# -TBC2: read conditions test case
#   -TBC21: valid read test case
#   -TBC22: invalid read test case
# -TBC3: write conditions test case
#   -TBC31: valid write test case
#   -TBC32: invalid write test case
# -TBC4: invalid cases
#
################################################################################
*/

`timescale 1ns / 1ps

module PISRAM_Tb ();
  // Declarations
  logic clk;

  // Design instantiation


  // Clock 
  initial begin
    clk = 0;
    forever #10 clk = ~clk;
  end

  // 

endmodule
