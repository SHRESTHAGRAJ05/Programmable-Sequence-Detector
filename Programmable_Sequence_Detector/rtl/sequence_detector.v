//============================================================================
// sequence_detector.v
// Programmable serial sequence detector (overlapping, Mealy-style output)
//
//  * Design-time configurable : parameter N (pattern length) and INIT_PATTERN
//  * Runtime programmable     : assert 'load' for one clock with the new
//                               pattern on 'pattern_in' and it is stored.
//
// Idea: keep the last N-1 received bits in a shift register ('hist').
//       Every cycle, glue the incoming bit x on the end -> 'window' (N bits).
//       If window == stored pattern, a match is flagged in the SAME cycle
//       (output depends on current input x => Mealy behaviour).
//
// Overlap is automatic: the shift register is never cleared after a match,
// so trailing bits of one match can start the next one.
//
// Bit order: pattern_in[N-1] is the FIRST bit that must arrive (oldest),
//            pattern_in[0]   is the LAST bit (newest).
//            e.g. 4'b1011 means bits arrive 1,0,1,1.
//============================================================================
`timescale 1ns/1ps
module sequence_detector #(
    parameter N = 4,                         // pattern length, must be >= 2
    parameter [N-1:0] INIT_PATTERN = 4'b1011 // pattern after reset
)(
    input  wire         clk,        // clock, one serial bit per rising edge
    input  wire         rst,        // synchronous, active-high reset
    input  wire         load,       // 1 = store pattern_in as new pattern
    input  wire [N-1:0] pattern_in, // new pattern (used only when load = 1)
    input  wire         x,          // serial data input
    output wire         detect      // 1 while the last bit of a match is on x
);

    reg [N-1:0] pattern_reg;  // currently active pattern
    reg [N-2:0] hist;         // last N-1 bits received
    reg [N-2:0] valid;        // valid[i]=1 once that history position holds a
                              // real bit (stops false matches right after
                              // reset, e.g. pattern 0000 vs. cleared history)

    // Current window = N-1 old bits + the bit arriving right now
    wire [N-1:0] window = {hist, x};
    wire [N-1:0] vnext  = {valid, 1'b1};

    // Mealy output: depends on state (hist, valid) AND current input x.
    // 'load' is excluded so the output is 0 in the cycle the pattern changes.
    assign detect = valid[N-2] && !load && (window == pattern_reg);

    always @(posedge clk) begin
        if (rst) begin
            pattern_reg <= INIT_PATTERN;
            hist        <= {(N-1){1'b0}};
            valid       <= {(N-1){1'b0}};
        end else if (load) begin
            pattern_reg <= pattern_in;       // program a new pattern
            hist        <= {(N-1){1'b0}};    // forget old bits (new pattern)
            valid       <= {(N-1){1'b0}};
        end else begin
            hist  <= window[N-2:0];          // shift: drop oldest, add x
            valid <= vnext[N-2:0];
        end
    end

endmodule
