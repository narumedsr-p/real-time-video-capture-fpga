module ov7670_config_master (
    input  wire clk,          // System Clock 100MHz
    input  wire reset,
    input  wire sccb_ready,   // From SCCB Controller
    output reg  [7:0] rom_addr,
    output reg  sccb_start,   // To SCCB Controller
    output reg  done          // Configuration Complete Flag
);

    reg [1:0] state;
    reg [23:0] delay_cnt;     // For startup/reset delay

    localparam IDLE  = 2'd0;
    localparam START = 2'd1;
    localparam WAIT  = 2'd2;
    localparam DONE  = 2'd3;

    // Wait at least 1ms after reset before starting config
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
                IDLE: begin
                    if (delay_cnt < STARTUP_DELAY) begin
                        delay_cnt <= delay_cnt + 1;
                    end else if (sccb_ready) begin
                        state <= START;
                    end
                end

                START: begin
                    sccb_start <= 1;
                    state <= WAIT;
                end

                WAIT: begin
                    sccb_start <= 0;
                    if (sccb_ready) begin
                        // Check if we reached the last register in ROM
                        if (rom_addr == 8'd13) begin
                            state <= DONE;
                        end else begin
                            rom_addr <= rom_addr + 1;
                            state <= IDLE;
                            // Small delay between registers
                            delay_cnt <= STARTUP_DELAY - 24'd5000; 
                        end
                    end
                end

                DONE: begin
                    done <= 1;
                end
            endcase
        end
    end
endmodule