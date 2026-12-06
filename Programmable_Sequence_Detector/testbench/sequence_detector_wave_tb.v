//============================================================================
// sequence_detector_wave_tb.v -- SHORT, simple testbench for screenshots
//
// Purpose: produce a clean waveform AND a readable table in the log.
// No tasks, no $random: just one 16-bit stream applied one bit per clock.
//
// Stream (first bit on the left): 1 0 1 1 0 1 1 0 0 1 0 1 1 1 0 0
// Hand prediction (pattern 1011, overlapping): detect = 1 at bits 4, 7, 13
//============================================================================
`timescale 1ns/1ps
module sequence_detector_wave_tb;

    reg        clk = 0;
    reg        rst = 1;               // start in reset
    reg        load = 0;
    reg  [3:0] pattern_in = 4'b0000;
    reg        x = 0;
    wire       detect;

    sequence_detector #(.N(4), .INIT_PATTERN(4'b1011)) dut (
        .clk(clk), .rst(rst), .load(load),
        .pattern_in(pattern_in), .x(x), .detect(detect)
    );

    always #5 clk = ~clk;             // 10 ns period

    reg [15:0] stream   = 16'b1011_0110_0101_1100;  // bits to send, left first
    reg [15:0] expected = 16'b0001_0010_0000_1000;  // hand-predicted detect
    integer    i;
    integer    errors = 0;
    integer    hits   = 0;

    initial begin
        $dumpfile("sequence_detector_wave.vcd");
        $dumpvars(0, sequence_detector_wave_tb);

        #12 rst = 0;                  // release reset after the first clock edge

        $display(" bit |  time  | x | history | detect | expected | result");
        $display("-----+--------+---+---------+--------+----------+-------");
        for (i = 0; i < 16; i = i + 1) begin
            @(negedge clk);
            x = stream[15 - i];       // apply next bit (stable before posedge)
            #3;                       // let the Mealy output settle
            if (detect) hits = hits + 1;
            if (detect !== expected[15 - i]) errors = errors + 1;
            $display(" %3d | %6t | %b |   %b   |   %b    |    %b     | %s",
                     i + 1, $time, x, dut.hist, detect, expected[15 - i],
                     (detect === expected[15 - i]) ? "ok" : "MISMATCH");
        end

        @(negedge clk);
        $display("-----+--------+---+---------+--------+----------+-------");
        $display("Detections = %0d (expected 3), mismatches = %0d", hits, errors);
        if (errors == 0 && hits == 3) $display("RESULT: PASS");
        else                          $display("RESULT: FAIL");
        $finish;
    end

endmodule
