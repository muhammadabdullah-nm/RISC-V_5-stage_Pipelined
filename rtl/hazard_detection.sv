`timescale 1ns / 1ps

// Load-use hazard detection (instruction in ID vs. load in EX).
// Stalls only when the ID instruction really reads the register (rs1/rs2 fields of
// I-type/U/J instructions are immediate bits) and rd != x0.
module hazard_detection(
    output logic PCWrite, IFDWrite,
    output logic muxSel,
    input IdExMemRead,
    input [4:0] rs1, rs2, rd,
    input [6:0] idOpcode
    );

    logic useRs1, useRs2, hazard;

    always_comb
    begin
        useRs1 = !(idOpcode == 7'b0110111 || idOpcode == 7'b0010111 || idOpcode == 7'b1101111); // not LUI/AUIPC/JAL
        useRs2 =  (idOpcode == 7'b0110011 || idOpcode == 7'b0100011 || idOpcode == 7'b1100011); // R, store, branch

        hazard = IdExMemRead && (rd != 5'd0) &&
                 ((useRs1 && rd == rs1) || (useRs2 && rd == rs2));

        if(hazard)
            begin
                PCWrite = 0;  //stall the PC
                IFDWrite = 0; //stall IF/ID and decode-stage control regs
                muxSel = 0;   //bubble: zero RegWrite/MemWrite into EX
            end
        else
            begin
                PCWrite = 1;
                IFDWrite = 1;
                muxSel = 1;
            end
    end
endmodule