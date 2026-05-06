`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Racha Hardware
// Engineer: Narumedsr Pitayachamrat, Narongwas Benjalux, Kannawich Munsak
// 
// Create Date: 04/05/2026 10:40:50 AM
// Design Name: OV7670-ROM
// Module Name: ov7670_rom
// Project Name: Real-Time-Video-Capture-FPGA
// Target Devices: Xilinx Artix-7 Basys3
// Tool Versions: Vivado 2025.2
// Description: Configuration ROM storing the initialization sequence for the 
//              OV7670 camera sensor. Contains 166 optimized register settings 
//              for VGA resolution, RGB565 color format, and DSP calibrations 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Revision 0.02 - Release1
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module ov7670_rom (
    input  wire [7:0] addr,    // ROM Address input from ov7670_config_master
    output reg  [15:0] dout    // 16-bit Data output: {Register_Addr, Register_Data}
);

    always @(*) begin
        case (addr)
            // 1. Initial System Reset & Delay
            0:  dout <= 16'h12_80; // COM7: Soft reset all registers to default values
            1:  dout <= 16'hFF_F0; // Dummy command: Provides delay for camera stabilization post-reset
            
            // 2. Core Image Format & Resolution (VGA RGB565)
            2:  dout <= 16'h12_04; // COM7: Select VGA resolution and RGB output
            3:  dout <= 16'h40_d0; // COM15: Set RGB565 output range [00] to [FF]
            4:  dout <= 16'h3a_04; // TSLB: Set output sequence and enable line/pixel counting
            5:  dout <= 16'h3d_c8; // COM13: Enable Gamma and Color Matrix; Disable UV saturation
            6:  dout <= 16'h1e_00; // MVFP: Mirror/V-Flip (Set to 00 for standard orientation)
            7:  dout <= 16'h6b_00; // DBLV: PLL control and clock doubling
            8:  dout <= 16'h32_b6; // HREF: Define horizontal frame start/stop offsets
            
            // 3. Window & Frame Timing Control
            9:  dout <= 16'h17_13; // HSTART
            10: dout <= 16'h18_01; // HSTOP
            11: dout <= 16'h19_02; // VSTART
            12: dout <= 16'h1a_7a; // VSTOP
            13: dout <= 16'h03_0a; // VREF
            14: dout <= 16'h0c_00; // COM3
            15: dout <= 16'h3e_00; // COM14: Scaling and manual clock divider control
            
            // 4. Color Correction & DSP Tuning
            // Digital Signal Processing (DSP) settings for sharpness, 
            // noise reduction, and white balance calibration.
            16: dout <= 16'h70_00;
            17: dout <= 16'h71_00;
            18: dout <= 16'h72_00;
            19: dout <= 16'h73_00;
            20: dout <= 16'ha2_02;
            21: dout <= 16'h11_80; // CLKRC: Internal clock prescaler
            
            // 5. Gamma Curve Configuration
            // Defines the non-linear luminance response to simulate human vision.
            22: dout <= 16'h7a_20; 23: dout <= 16'h7b_1c; 24: dout <= 16'h7c_28;
            25: dout <= 16'h7d_3c; 26: dout <= 16'h7e_55; 27: dout <= 16'h7f_68;
            28: dout <= 16'h80_76; 29: dout <= 16'h81_80; 30: dout <= 16'h82_88;
            31: dout <= 16'h83_8f; 32: dout <= 16'h84_96; 33: dout <= 16'h85_a3;
            34: dout <= 16'h86_af; 35: dout <= 16'h87_c4; 36: dout <= 16'h88_d7;
            37: dout <= 16'h89_e8;
            
            // 6. Automatic Exposure & Gain Control (AEC/AGC)
            38: dout <= 16'h13_e0; // COM8: Enable AGC, AEC, and White Balance
            39: dout <= 16'h00_00; // GAIN: Gain setting
            40: dout <= 16'h10_00; // AECH: Exposure MSB
            41: dout <= 16'h0d_00; // COM4
            42: dout <= 16'h14_28; // COM9: AGC/AEC limit control
            
            // 7. Advanced Matrix & Light Conditioning
            43: dout <= 16'ha5_05; 44: dout <= 16'hab_07; 45: dout <= 16'h24_75;
            46: dout <= 16'h25_63; 47: dout <= 16'h26_a5; 48: dout <= 16'h9f_78;
            49: dout <= 16'ha0_68; 50: dout <= 16'ha1_03; 51: dout <= 16'ha6_df;
            52: dout <= 16'ha7_df; 53: dout <= 16'ha8_f0; 54: dout <= 16'ha9_90;
            55: dout <= 16'haa_94;
            
            // 8. General Purpose & System Logic
            56: dout <= 16'h13_ef; // COM8 (Update): Final AEC/AGC tuning
            57: dout <= 16'h0e_61; 58: dout <= 16'h0f_4b; 59: dout <= 16'h16_02;
            60: dout <= 16'h21_02; 61: dout <= 16'h22_91; 62: dout <= 16'h29_07;
            63: dout <= 16'h33_0b; 64: dout <= 16'h35_0b; 65: dout <= 16'h37_1d;
            66: dout <= 16'h38_71; 67: dout <= 16'h39_2a; 68: dout <= 16'h3c_78;
            69: dout <= 16'h4d_40; 70: dout <= 16'h4e_20; 71: dout <= 16'h69_00;
            72: dout <= 16'h74_19; 73: dout <= 16'h8d_4f; 74: dout <= 16'h8e_00;
            75: dout <= 16'h8f_00; 76: dout <= 16'h90_00; 77: dout <= 16'h91_00;
            78: dout <= 16'h92_00; 79: dout <= 16'h96_00; 80: dout <= 16'h9a_80;
            81: dout <= 16'hb0_84; 82: dout <= 16'hb1_0c; 83: dout <= 16'hb2_0e;
            84: dout <= 16'hb3_82; 85: dout <= 16'hb8_0a;
            
            // 9. Color Space Matrix (Standard Coefficients)
            // Adjusts how the sensor maps captured light to RGB components.
            86: dout <= 16'h43_14; 87: dout <= 16'h44_f0; 88: dout <= 16'h45_34;
            89: dout <= 16'h46_58; 90: dout <= 16'h47_28; 91: dout <= 16'h48_3a;
            92: dout <= 16'h59_88; 93: dout <= 16'h5a_88; 94: dout <= 16'h5b_44;
            95: dout <= 16'h5c_67; 96: dout <= 16'h5d_49; 97: dout <= 16'h5e_0e;
            
            // 10. Additional DSP & Noise Filtering
            98: dout <= 16'h64_04; 99: dout <= 16'h65_20; 100: dout <= 16'h66_05;
            101: dout <= 16'h94_04; 102: dout <= 16'h95_08; 103: dout <= 16'h6c_0a;
            104: dout <= 16'h6d_55; 105: dout <= 16'h6e_11; 106: dout <= 16'h6f_9f;
            107: dout <= 16'h6a_40; 108: dout <= 16'h01_40; 109: dout <= 16'h02_40;
            110: dout <= 16'h13_e7; 111: dout <= 16'h15_00; 112: dout <= 16'h4f_80;
            113: dout <= 16'h50_80; 114: dout <= 16'h51_00; 115: dout <= 16'h52_22;
            116: dout <= 16'h53_5e; 117: dout <= 16'h54_80; 118: dout <= 16'h58_9e;
            119: dout <= 16'h41_08; 120: dout <= 16'h3f_00; 121: dout <= 16'h75_05;
            122: dout <= 16'h76_e1; 123: dout <= 16'h4c_00; 124: dout <= 16'h77_01;
            125: dout <= 16'h4b_09; 126: dout <= 16'hc9_f0; 127: dout <= 16'h41_38;
            128: dout <= 16'h56_40; 129: dout <= 16'h34_11; 130: dout <= 16'h3b_02;
            131: dout <= 16'ha4_89; 132: dout <= 16'h96_00; 133: dout <= 16'h97_30;
            134: dout <= 16'h98_20; 135: dout <= 16'h99_30; 136: dout <= 16'h9a_84;
            137: dout <= 16'h9b_29; 138: dout <= 16'h9c_03; 139: dout <= 16'h9d_4c;
            140: dout <= 16'h9e_3f; 141: dout <= 16'h78_04; 142: dout <= 16'h79_01;
            143: dout <= 16'hc8_f0; 144: dout <= 16'h79_0f; 145: dout <= 16'hc8_00;
            146: dout <= 16'h79_10; 147: dout <= 16'hc8_7e; 148: dout <= 16'h79_0a;
            149: dout <= 16'hc8_80; 150: dout <= 16'h79_0b; 151: dout <= 16'hc8_01;
            152: dout <= 16'h79_0c; 153: dout <= 16'hc8_0f; 154: dout <= 16'h79_0d;
            155: dout <= 16'hc8_20; 156: dout <= 16'h79_09; 157: dout <= 16'hc8_80;
            158: dout <= 16'h79_02; 159: dout <= 16'hc8_c0; 160: dout <= 16'h79_03;
            161: dout <= 16'hc8_40; 162: dout <= 16'h79_05; 163: dout <= 16'hc8_30;
            164: dout <= 16'h79_26; 165: dout <= 16'h09_03;
            
            // 11. Final Synchronization & Termination
            166: dout <= 16'h3b_42; // Final sync register or terminating command
            
            default: dout <= 16'hFF_FF; // Default state: High-Z or Invalid address response
        endcase
    end
endmodule