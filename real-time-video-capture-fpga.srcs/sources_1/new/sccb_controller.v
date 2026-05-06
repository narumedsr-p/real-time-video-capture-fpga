`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Racha Hardware
// Engineer: Narumedsr Pitayachamrat, Narongwas Benjalux, Kannawich Munsak
// 
// Create Date: 04/05/2026 10:56:41 AM
// Design Name: SCCB-Controller
// Module Name: sccb_controller
// Project Name: Real-Time-Video-Capture-FPGA
// Target Devices: Xilinx Artix-7 Basys3
// Tool Versions: Vivado 2025.2
// Description: Serial Camera Control Bus (SCCB) master interface. Responsible 
//              for generating precise I2C-like clock (SIOC) and bidirectional 
//              data (SIOD) signals to write configuration data into the 
//              camera's internal registers.
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Revision 0.02 - Release1
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module sccb_controller (
    input  wire clk,            // System Clock (e.g., 100MHz)
    input  wire reset,          // Asynchronous Reset
    input  wire start_tx,       // Trigger to initiate a 3-phase write cycle
    input  wire [7:0] reg_addr, // Target register sub-address
    input  wire [7:0] reg_data, // Data to be written to the register
    output reg  ready,          // Interface status: High when idle and ready for next command
    output reg  sioc,           // SCCB Serial Clock (SIO_C)
    inout  wire siod            // SCCB Serial Data (SIO_D) - Bidirectional
);
    // Timing Parameters
    parameter CLK_FREQ = 100000000;  
    parameter SCCB_FREQ = 100000;    // 100 kHz SCL frequency for stable transmission
    
    // Divide the clock into 4 quarters to handle SIOC/SIOD timing transitions
    localparam COUNTER_MAX = CLK_FREQ / (SCCB_FREQ * 4);  

    reg [7:0] id_shift, addr_shift, data_shift;  
    reg [2:0] state;         // FSM current state
    reg [3:0] bit_cnt;       // Bit counter for the current 8-bit phase
    reg [1:0] phase_cnt;     // Phase counter (0: ID, 1: Sub-addr, 2: Data)
    reg [15:0] clk_cnt;      // Clock divider counter
    reg [1:0] quarter_cnt;   // Subdivision counter for clock phase control
    
    // Bidirectional Buffer Control for SIOD
    reg siod_out;            // Data to be driven onto the bus
    reg siod_oe;             // Output Enable: '1' to drive bus, '0' for High-Z (listening)
    assign siod = siod_oe ? siod_out : 1'bz;

    // FSM States
    localparam IDLE   = 3'd0; // Waiting for start_tx
    localparam START  = 3'd1; // Generate Start Condition
    localparam SEND   = 3'd2; // Shift out 8 bits of data
    localparam ACK    = 3'd3; // Handle 9th bit (Don't Care/ACK)
    localparam STOP   = 3'd4; // Generate Stop Condition
    localparam WAIT   = 3'd5; // Inter-packet delay

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= IDLE;
            ready <= 1;
            sioc <= 1;
            siod_out <= 1;
            siod_oe <= 1;
            clk_cnt <= 0;
            quarter_cnt <= 0;
        end else begin
            // Clock Divider & Quarter-phase Generator
            if (clk_cnt < COUNTER_MAX - 1) begin
                clk_cnt <= clk_cnt + 1;
            end else begin
                clk_cnt <= 0;
                quarter_cnt <= quarter_cnt + 1;

                case (state)
                    // IDLE: Default bus state (SIOC=1, SIOD=1)
                    IDLE: begin
                        ready <= 1;
                        sioc <= 1;
                        siod_out <= 1;
                        siod_oe <= 1;
                        if (start_tx) begin
                            id_shift   <= 8'h42; // Standard OV7670 Write ID
                            addr_shift <= reg_addr;
                            data_shift <= reg_data;
                            ready <= 0;
                            state <= START;
                            quarter_cnt <= 0;
                        end
                    end

                    // START: Transition SIOD High-to-Low while SIOC is High
                    START: begin
                        case (quarter_cnt)
                            2'd0: siod_out <= 1;
                            2'd1: siod_out <= 0;
                            2'd2: sioc <= 0;
                            2'd3: begin state <= SEND; bit_cnt <= 0; phase_cnt <= 0; end
                        endcase
                    end

                    // SEND: Serial data output with SIOC clock generation
                    SEND: begin
                        case (quarter_cnt)
                            2'd0: begin
                                // Select data based on current transmission phase
                                if (phase_cnt == 0)      siod_out <= id_shift[7];
                                else if (phase_cnt == 1) siod_out <= addr_shift[7];
                                else                     siod_out <= data_shift[7];
                            end
                            2'd1: sioc <= 1; // Pulse SIOC High for sampling
                            2'd2: sioc <= 1;
                            2'd3: begin
                                sioc <= 0; // Prepare for next bit transition
                                if (bit_cnt == 7) begin
                                    state <= ACK;
                                end else begin
                                    bit_cnt <= bit_cnt + 1;
                                    // Left shift the active register to fetch the next bit
                                    if (phase_cnt == 0)      id_shift   <= {id_shift[6:0],   1'b0};
                                    else if (phase_cnt == 1) addr_shift <= {addr_shift[6:0], 1'b0};
                                    else                     data_shift <= {data_shift[6:0], 1'b0};
                                end
                            end
                        endcase
                    end

                    // ACK: 9th bit handling (Slave ACK/Don't Care)
                    ACK: begin
                        case (quarter_cnt)
                            2'd0: siod_oe <= 0; // Release bus (High-Z) for ACK bit
                            2'd1: sioc <= 1;
                            2'd2: sioc <= 1;
                            2'd3: begin
                                sioc <= 0;
                                siod_oe <= 1; // Re-claim bus for next phase
                                if (phase_cnt == 2) state <= STOP;
                                else begin 
                                    state <= SEND; 
                                    bit_cnt <= 0; 
                                    phase_cnt <= phase_cnt + 1; 
                                    quarter_cnt <= 0;
                                end
                            end
                        endcase
                    end

                    // STOP: Transition SIOD Low-to-High while SIOC is High
                    STOP: begin
                        case (quarter_cnt)
                            2'd0: siod_out <= 0;
                            2'd1: sioc <= 1;
                            2'd2: siod_out <= 1;
                            2'd3: state <= WAIT;
                        endcase
                    end

                    // WAIT: Inter-packet safety delay
                    WAIT: begin
                        if (quarter_cnt == 3) state <= IDLE;
                    end
                endcase
            end
        end
    end
endmodule