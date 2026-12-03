
module instruction_memory (
    input  logic [31:0] i_addr,
    output logic [31:0] o_instruction
);

    always_comb begin

        case (i_addr[9:2])

            8'd0:  o_instruction = 32'h20010000;
            8'd1:  o_instruction = 32'h20020004;
            8'd2:  o_instruction = 32'h20030000;
            8'd3:  o_instruction = 32'h8C240000;

            8'd4:  o_instruction = 32'h00641820;
            8'd5:  o_instruction = 32'h20210004;
            8'd6:  o_instruction = 32'h2042FFFF;
            8'd7:  o_instruction = 32'h10400002;

            8'd8:  o_instruction = 32'h08000003;
            8'd9:  o_instruction = 32'h2007007B;
            8'd10: o_instruction = 32'hAC030010;
            8'd11: o_instruction = 32'h0800000B;

            default: o_instruction = 32'h00000000;

        endcase

    end

endmodule
