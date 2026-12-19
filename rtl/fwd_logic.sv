`timescale 1ns / 1ps

module fwd_logic(
    input exMemRegWEn, memWBRegWEn,
    input [4:0] exMemRd, memWBRd, rs1, rs2,
    input useA, useB,            // operand A / B really comes from a register (not PC / immediate)
    output logic [1:0] fwdA, fwdB
    );

    always_comb
    begin
        // default: no forwarding (use the value that came through the A/B select muxes)
        fwdA = 2'b10;
        fwdB = 2'b10;

        // rs1: the newer result (EX/MEM) wins over the older one (MEM/WB)
        if (useA && exMemRegWEn && exMemRd != 0 && exMemRd == rs1)
            fwdA = 2'b00;
        else if (useA && memWBRegWEn && memWBRd != 0 && memWBRd == rs1)
            fwdA = 2'b01;

        // rs2: same rule. For I-type / load / store address the rs2 field is part of the
        // immediate, so useB is 0 there and nothing is forwarded over the immediate.
        if (useB && exMemRegWEn && exMemRd != 0 && exMemRd == rs2)
            fwdB = 2'b00;
        else if (useB && memWBRegWEn && memWBRd != 0 && memWBRd == rs2)
            fwdB = 2'b01;
    end

endmodule