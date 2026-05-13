module cocotb_iverilog_dump();
initial begin
    string dumpfile_path;    if ($value$plusargs("dumpfile_path=%s", dumpfile_path)) begin
        $dumpfile(dumpfile_path);
    end else begin
        $dumpfile("D:\\Chula\\hwsyn\\Project_fin\\Real-Time-Video-Capture-FPGA\\real-time-video-capture-fpga.srcs\\sim_1\\new\\sim_build\\image_filter.fst");
    end
    $dumpvars(0, image_filter);
end
endmodule
