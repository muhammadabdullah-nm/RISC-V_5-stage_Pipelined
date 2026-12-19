`timescale 1ns / 1ps

module inst_mem
#(parameter IMEM_DEPTH=32)
(
input [31:0] addr,
input IFDWrite,
output logic [31:0] dataR
    );
    logic [31:0] tempaddr;
    
    reg [32-1:0] instrFile [IMEM_DEPTH-1:0];
    initial
    begin
        $readmemh("reg_im.mem", instrFile, 0, IMEM_DEPTH-1);
    end

    always_comb
    begin 
        // always fetch: PC is frozen on a stall and IF/ID holds via its own enable
        tempaddr={2'b00,addr[31:2]};
        dataR=instrFile[tempaddr];
    end
endmodule