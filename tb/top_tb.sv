// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps

module top_tb();

    reg clk, reset;

    // Instantiate the design module
    top uut (
        .clk(clk),
        .reset(reset)
    );

    // Clock generation
    always begin
        #5 clk = ~clk; // Toggle clock every 5 ns
    end

    initial begin
      	$dumpfile("dump.vcd");
		$dumpvars(0, top_tb);
        // Initialize signals
        //add
        clk = 0;
        reset = 0;
       

        // Reset the system
        #10 reset = 1;
        $writememh("reg_out.mem",    uut.rf.regFile,          0, 31);
        $writememb("data_out.mem",   uut.dataMemDUT.dataFile, 0, 31);
		
    end
  
  `include "check.sv"

endmodule