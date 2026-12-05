/*
################################################################################
# -PARENT NAME: None
# -MODULE NAME: MISRAM.sv
# -FILE CREATED: 9-Oct-2026
# -FILE REVISED [DATE]: see commit history
# -DESCRIPTION: (Parallel Interfaced) SRAM
#
################################################################################
# Note:
#
# !!! After a read the dataLines_io should left alone for 1 cycle !!!
#
################################################################################
*/

`timescale 1ns / 1ps

module MISRAM #(
    parameter int unsigned BIT_WIDTH = 8,
    parameter int unsigned RAM_SIZE  = 256
) ();

  generate
    begin : Parameters_Checks
      if (BIT_WIDTH <= 1) $fatal(1, "BIT_WIDTH with value %0d is not allowed", BIT_WIDTH);
      if (RAM_SIZE <= 1) $fatal(1, "RAM_SIZE with value %0d is not allowed", RAM_SIZE);
    end
  endgenerate

  logic [BIT_WIDTH - 1 : 0] storage[0 : RAM_SIZE - 1];  // the storage 

endmodule
