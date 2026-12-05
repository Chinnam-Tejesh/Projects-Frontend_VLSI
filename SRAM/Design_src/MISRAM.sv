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
# !!! During the read, dataLines_io should be unchanged for 1 cycle !!!
#
################################################################################
*/

`timescale 1ns / 1ps

module MISRAM #(
    parameter int unsigned BIT_WIDTH = 8,
    parameter int unsigned RAM_SIZE  = 256
) (
    input clk_i,  // System Clock 
    rstOut_n_i,  // Reset intermediary memories - synchronous

    input dataIO_En_i,
    // Data IO Enable (1: dataIn write, 0: dataOut read)

    input [$clog2(RAM_SIZE) - 1 : 0] addressLines_i,

    inout wire [BIT_WIDTH - 1 : 0] dataLines_io,  //inout port

    output logic invalidOp_o
);

  generate
    begin : Parameters_Checks
      if (BIT_WIDTH <= 1) $fatal(1, "BIT_WIDTH with value %0d is not allowed", BIT_WIDTH);
      if (RAM_SIZE <= 1) $fatal(1, "RAM_SIZE with value %0d is not allowed", RAM_SIZE);
    end
  endgenerate

  logic [BIT_WIDTH - 1 : 0] storage[0 : RAM_SIZE - 1];  // the storage
  logic [BIT_WIDTH - 1 : 0] out_temp;  // holds the values (saefty)

  always_ff @(posedge clk_i) begin
    if (!rstOut_n_i) begin : reset
      out_temp <= '0;
      invalidOp_o <= 1'b0;
    end else begin
      invalidOp_o <= 0;  // default value

      if (!dataIO_En_i) begin : ReadOperation
        if (addressLines_i < RAM_SIZE) begin
          out_temp <= storage[addressLines_i];
        end else begin
          invalidOp_o <= 1'b1;
        end

      end else begin : WriteOperation
        if (addressLines_i < RAM_SIZE) begin
          storage[addressLines_i] <= dataLines_io;
        end else begin
          invalidOp_o <= 1'b1;
        end
      end

    end

  end

  assign dataLines_io = (!dataIO_En_i) ? out_temp : 'z;

endmodule
