`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Racha Hardware
// Engineer: Narumedsr Pitayachamrat, Narongwas Benjalux, Kannawich Munsak
// 
// Create Date: 04/05/2026 10:40:50 AM
// Design Name: OV7670-Config-Master
// Module Name: ov7670_config_master
// Project Name: Real-Time-Video-Capture-FPGA
// Target Devices: Xilinx Artix-7 Basys3
// Tool Versions: Vivado 2025.2
// Description: Top-level Finite State Machine (FSM) for camera initialization. 
//              Iterates through the ov7670_rom, fetches register addresses and 
//              data, and triggers the sccb_controller to execute the write 
//              operations during system power-up.
// Dependencies: ov7670_rom, sccb_controller
// 
// Revision:
// Revision 0.01 - File Created
// Revision 0.02 - Release1
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module ov7670_config_master (
    input  wire clk,         // System clock
    input  wire reset,       // System reset (Asynchronous)
    input  wire sccb_ready,  // Status signal: '1' when SCCB interface is idle/ready
    output reg  [7:0] rom_addr, // Address pointer for the configuration ROM
    output reg  sccb_start,  // Trigger signal to initiate SCCB transmission
    output reg  done         // Status signal: '1' when all registers are configured
);

    // State Machine & Timing Parameters
    reg [1:0] state;
    reg [23:0] delay_cnt;

    // FSM State Definitions
    localparam IDLE  = 2'd0; // Wait for startup delay or inter-command pause
    localparam START = 2'd1; // Assert SCCB start signal
    localparam WAIT  = 2'd2; // Wait for SCCB transmission to complete
    localparam DONE  = 2'd3; // Final state after all registers are written

    // Power-on reset delay to ensure camera sensor is ready for SCCB commands
    localparam STARTUP_DELAY = 24'd1000000; 

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= IDLE;
            rom_addr <= 0;
            sccb_start <= 0;
            done <= 0;
            delay_cnt <= 0;
        end else begin
            case (state)
                // IDLE: Handle power-on delay and inter-command spacing
                IDLE: begin
                    if (delay_cnt < STARTUP_DELAY) begin
                        delay_cnt <= delay_cnt + 1;
                    end else if (sccb_ready) begin
                        state <= START;
                    end
                end

                // START: Initiate SCCB write transaction
                START: begin
                    sccb_start <= 1; 
                    // Transition once the SCCB interface acknowledges the start trigger
                    if (sccb_ready == 0) begin 
                        sccb_start <= 0; 
                        state <= WAIT;
                    end
                end

                // WAIT: Monitor transmission progress
                WAIT: begin
                    if (sccb_ready == 1) begin
                        // Check if the end of ROM (Index 166) has been reached
                        if (rom_addr == 8'd166) begin  
                            state <= DONE;
                        end else begin
                            rom_addr <= rom_addr + 1;
                            state <= IDLE;
                            // Add a small delay between consecutive register writes
                            // to ensure the camera hardware can process the data.
                            delay_cnt <= STARTUP_DELAY - 24'd50000; 
                        end
                    end
                end

                // DONE: Configuration sequence finished
                DONE: begin
                    done <= 1;
                end

                default: state <= IDLE;
            endcase
        end
    end
endmodule