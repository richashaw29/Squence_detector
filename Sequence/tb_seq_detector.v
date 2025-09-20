`timescale 1ns/1ps
module tb_seq_detector;
    reg clk, reset, x;
    wire z;

    // Instantiate DUT
    seq_detector dut (.clk(clk), .reset(reset), .x(x), .z(z));

    // Clock generator (10ns period)
    always #5 clk = ~clk;

    initial begin
        // Dump waveforms
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_seq_detector);

        // Init
        clk = 0; reset = 1; x = 0;
        #10 reset = 0;

        // Input sequence: 1,0,1,1 (pattern = 1011)
        #10 x=1; 
        #10 x=0;
        #10 x=1;
        #10 x=1; // output should go HIGH here

        #20 $finish;
    end
endmodule
