module cocotb_iverilog_dump();
initial begin
    string dumpfile_path;    if ($value$plusargs("dumpfile_path=%s", dumpfile_path)) begin
        $dumpfile(dumpfile_path);
    end else begin
        $dumpfile("C:\\Users\\porsc\\HW_Project\\Real-Time-Video-Capture-FPGA\\real-time-video-capture-fpga.srcs\\sources_1\\new\\sim_build\\ov7670_config_master\\ov7670_config_master.fst");
    end
    $dumpvars(0, ov7670_config_master);
end
endmodule
