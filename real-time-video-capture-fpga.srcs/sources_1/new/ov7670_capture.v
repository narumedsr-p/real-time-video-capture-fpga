`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/05/2026 10:40:50 AM
// Design Name: 
// Module Name: ov7670_capture
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module ov7670_capture(
    input  wire clk,     // 🚨 เพิ่ม Clock 100MHz ของบอร์ดเข้ามา!
    input  wire pclk,    // PCLK จากกล้องจะกลายเป็นแค่ Data ธรรมดา
    input  wire vsync,
    input  wire href,
    input  wire [7:0] d,
    output wire [16:0] addr, 
    output reg  [11:0] dout,
    output reg  we
);

    // ==========================================
    // 1. ระบบกรองสัญญาณ (Debouncer / Synchronizer)
    // ==========================================
    reg pclk_r1, pclk_r2;
    reg vsync_r1, vsync_r2;
    reg href_r1, href_r2;
    reg [7:0] d_r1, d_r2;

    always @(posedge clk) begin
        // เอาสัญญาณจากกล้องมาพักไว้ใน 100MHz Domain ป้องกัน Noise
        pclk_r1 <= pclk;     pclk_r2 <= pclk_r1;
        vsync_r1 <= vsync;   vsync_r2 <= vsync_r1;
        href_r1 <= href;     href_r2 <= href_r1;
        d_r1 <= d;           d_r2 <= d_r1;
    end

    // สร้างตัวจับจังหวะ "ขาขึ้นของ PCLK ที่ถูกกรองจนสะอาดแล้ว"
    wire pclk_rising = (pclk_r1 == 1'b1 && pclk_r2 == 1'b0);

    // ==========================================
    // 2. ลอจิกจัดการภาพ
    // ==========================================
    reg [9:0] x_cnt;
    reg [9:0] y_cnt;
    reg [7:0] d_latch;
    reg byte_phase;
    reg old_href;

    assign addr = (y_cnt[9:1] * 17'd320) + x_cnt[9:1];

    always @(posedge clk) begin
        // วงจรจะทำงานก็ต่อเมื่อ PCLK ของกล้องขยับ 1 จังหวะแบบชัวร์ๆ เท่านั้น
        if (pclk_rising) begin
            old_href <= href_r2;

            if (vsync_r2 == 1'b1) begin
                x_cnt <= 0;
                y_cnt <= 0;
                byte_phase <= 0;
                we <= 0;
            end else begin
                // ล็อก Byte ให้เริ่มใหม่ทุกครั้งที่ขึ้นบรรทัด (ป้องกันสีเต้น)
                if (old_href == 1'b0 && href_r2 == 1'b1) begin
                    byte_phase <= 0;
                    x_cnt <= 0;
                end
                
                if (old_href == 1'b1 && href_r2 == 1'b0) begin
                    y_cnt <= y_cnt + 1;
                end

                if (href_r2 == 1'b1) begin
                    if (byte_phase == 0) begin
                        d_latch <= d_r2;
                        byte_phase <= 1;
                        we <= 0;
                    end else begin
                        byte_phase <= 0;
                        if (x_cnt[0] == 0 && y_cnt[0] == 0 && x_cnt < 640 && y_cnt < 480) begin
                            dout <= {d_latch[7:4], d_latch[2:0], d_r2[7], d_r2[4:1]};
                            we <= 1'b1;
                        end else begin
                            we <= 0;
                        end
                        x_cnt <= x_cnt + 1;
                    end
                end else begin
                    we <= 0;
                end
            end
        end else begin
            we <= 0; // ถ้า PCLK ไม่ได้กระดิก ห้ามเขียน BRAM เด็ดขาด!
        end
    end
endmodule