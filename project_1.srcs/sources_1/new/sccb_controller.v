module sccb_controller (
    input  wire clk,
    input  wire reset,
    input  wire start_tx,
    input  wire [7:0] reg_addr,
    input  wire [7:0] reg_data,
    output reg  ready, // flag to tell master
    output reg  sioc, 
    inout  wire siod
);

    parameter CLK_FREQ = 100000000; // Basys3 clk 100MHz
    parameter SCCB_FREQ = 300000; // SCCB clk 100 kHz
    localparam COUNTER_MAX = CLK_FREQ / (SCCB_FREQ * 4); // detect time reach new quarter

    reg [7:0] id_shift, addr_shift, data_shift; // buffer from master
    reg [2:0] state; // current state
    reg [3:0] bit_cnt; // current bit send
    reg [1:0] phase_cnt;
    // 0: Send Id address (8'h42)
    // 1: Send Register address
    // 2: Send Write Data
    reg [15:0] clk_cnt;
    reg [1:0] quarter_cnt;
    // Quarter cnt
    // 0: change siod while sioc low
    // 1: change sioc to high
    // 2: stable period (ov7670 read value)
    // 3: change sioc to low
    
    reg siod_out;
    reg siod_oe; // output enable
    assign siod = siod_oe ? siod_out : 1'bz;

    localparam IDLE   = 3'd0;
    localparam START  = 3'd1;
    localparam SEND   = 3'd2;
    localparam ACK    = 3'd3;
    localparam STOP   = 3'd4;
    localparam WAIT   = 3'd5;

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
            if (clk_cnt < COUNTER_MAX - 1) begin
                clk_cnt <= clk_cnt + 1;
            end else begin
                clk_cnt <= 0;
                quarter_cnt <= quarter_cnt + 1;

                case (state)
                    IDLE: begin
                    // sioc = 1, siod = 1
                        ready <= 1;
                        sioc <= 1;
                        siod_out <= 1;
                        siod_oe <= 1;
                        if (start_tx) begin
                            id_shift   <= 8'h42;
                            addr_shift <= reg_addr;
                            data_shift <= reg_data;
                            ready <= 0;
                            state <= START;
                            quarter_cnt <= 0;
                        end
                    end

                    START: begin
                    // sioc = 1, siod = 1->0 (start)
                        case (quarter_cnt)
                            2'd0: siod_out <= 1;
                            2'd1: siod_out <= 0;
                            2'd2: sioc <= 0;
                            2'd3: begin state <= SEND; bit_cnt <= 0; phase_cnt <= 0; end
                        endcase
                    end

                    SEND: begin
                    // send 3 phase write transmission {id_adrr,addr_shift,data_shift} 
                        case (quarter_cnt)
                            2'd0: begin
                                if (phase_cnt == 0)      siod_out <= id_shift[7];
                                else if (phase_cnt == 1) siod_out <= addr_shift[7];
                                else                     siod_out <= data_shift[7];
                            end
                            2'd1: sioc <= 1;
                            2'd2: sioc <= 1;
                            2'd3: begin
                                sioc <= 0;
                                if (bit_cnt == 7) begin
                                    state <= ACK;
                                end else begin
                                    bit_cnt <= bit_cnt + 1;
                                    if (phase_cnt == 0)      id_shift   <= {id_shift[6:0],   1'b0};
                                    else if (phase_cnt == 1) addr_shift <= {addr_shift[6:0], 1'b0};
                                    else                     data_shift <= {data_shift[6:0], 1'b0};
                                end
                            end
                        endcase
                    end

                    ACK: begin
                    // check current phase
                        case (quarter_cnt)
                            2'd0: siod_oe <= 0;
                            2'd1: sioc <= 1;
                            2'd2: sioc <= 1;
                            2'd3: begin
                                sioc <= 0;
                                siod_oe <= 1;
                                if (phase_cnt == 2) state <= STOP;
                                else begin state <= SEND; bit_cnt <= 0; phase_cnt <= phase_cnt + 1; 
                                quarter_cnt <= 0;
                               end
                            end
                        endcase
                    end

                    STOP: begin
                    // sioc = 1 -> siod = 0->1 (stop)
                        case (quarter_cnt)
                            2'd0: siod_out <= 0;
                            2'd1: sioc <= 1;
                            2'd2: siod_out <= 1;
                            2'd3: state <= WAIT;
                        endcase
                    end

                    WAIT: begin
                        if (quarter_cnt == 3) state <= IDLE;
                    end
                endcase
            end
        end
    end
endmodule