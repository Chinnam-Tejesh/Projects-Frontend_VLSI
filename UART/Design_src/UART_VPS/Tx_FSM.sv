/*
################################################################################
# -PARENT NAME: UART_Tx.sv
# -MODULE NAME: TX_FSM.sv
# -FILE CREATED: 27-Sep-2026
# -FILE REVISED [DATE]: see commit history
# -DESCRIPTION: Finite State Machine of scalable packet UART Transmitter
#
################################################################################
# Pre-Notes
# -This module will be more focused towards scalable functionality;
# -I am using Valid & Ready Elastic protocol handshaking (which is widely used compared Valid & Stop)
#
# Notes
# -Count (CONT): starts from 1 (1,2,3,...);
# -Index (INDX): starts from 0 (0,1,2,...);
# -Transaction Packet assumed: Start, Data, Parity, Stop;
# -Following LSB first transmission convention
# -keep all the parameter's & localparam's value above 0
# -Present State: ps and Next State: ns
################################################################################
*/


`timescale 1ns / 1ps

module Tx_FSM #(
    parameter START_CONT = 1,  // how many baud ticks START spans over
    parameter DATA_TX_CONT = 8,  // how many baud ticks DATA spans over
    parameter PARITY_TX_CONT = 1,  // how many baud ticks PARITY spans over
    parameter STOP_CONT = 1  // how many baud ticks STOP spans over
) (
    input Clk_In,  // System Clock
    input Rst_In,  // Reset - Synchronous & Active High 

    input  Tick_In,    // From Baud Rate Generator
    output BRG_En_Out, // To Baud Rate Generator

    input Req_Data,  // Request data from before system 
    input [(DATA_TX_CONT - 1) : 0] Data_Reg_In,  // Data lines for Data_Reg
    input [(PARITY_TX_CONT - 1) : 0] Parity_Reg_In,  // Data lines for Parity_Reg
    input Valid_In,

    output Port_Tx_Out
);
  localparam Total_States = START_CONT + DATA_TX_CONT + PARITY_TX_CONT + STOP_CONT; //for deciding FSM_State reg width
  //local params for Tx packet layout
  localparam Idel_State_Cont = 0;  // the state 0s is taken by idel
  //below localparams are scaled accordint to params
  //the start of an subpacket: previous subpacket + 1
  localparam Start_State_End_Cont = START_CONT;
  localparam DATA_State_End_Cont = START_CONT + DATA_TX_CONT;
  localparam Parity_State_End_Cont = START_CONT + DATA_TX_CONT + PARITY_TX_CONT;
  localparam Stop_State_End_Cont = START_CONT + DATA_TX_CONT + PARITY_TX_CONT + STOP_CONT;

  //internal registers
  logic [(DATA_TX_CONT - 1) : 0] Data_Reg_ps, Data_Reg_ns;  //holds the TX DATA bits
  logic [(PARITY_TX_CONT - 1) : 0] Parity_Reg_ps;  //holds the TX PARITY bits
  logic [$clog2(Total_States + 1)-1:0] FSM_State_ps, FSM_State_ns;  //holds the current state of FSM

  logic Port_Tx_Drive;

  //FSM State counter block
  always_ff @(posedge Clk_In) begin
    if (Rst_In) begin
      FSM_State_ps <= 0;
    end else begin

    end
  end
  assign FSM_State_ns = (FSM_State_ps == Stop_State_End_Cont) ? 0 : FSM_State_ps + 1;

  //Data capture & update block

  //Output driving block

endmodule
