module ov7670_rom (
    input  wire [7:0] addr,
    output reg  [15:0] data
);

   always @(*) begin
        case (addr)
            8'd0:  data = 16'h1280; // Reset
            8'd1:  data = 16'h120C; // COM7: QVGA + RGB Output
            8'd2:  data = 16'h1101; // CLKRC: Internal Clock
            8'd3:  data = 16'h40D0; // COM15: RGB444 + Full Range
            8'd4:  data = 16'h8C02; // RGB444: Enable
            8'd5:  data = 16'h4208; // COM17: Normal Image (Change to 4208 for Color Bar)
            8'd6:  data = 16'h1711; // HSTART
            8'd7:  data = 16'h1861; // HSTOP
            8'd8:  data = 16'h32A4; // HREF
            8'd9:  data = 16'h1903; // VSTART
            8'd10: data = 16'h1A7B; // VSTOP
            8'd11: data = 16'h0C00; // COM3
            8'd12: data = 16'h3E00; // COM14
            8'd13: data = 16'h13E7; // COM8: AEC, AGC, AWB
            default: data = 16'hFFFF;
        endcase
    end
endmodule