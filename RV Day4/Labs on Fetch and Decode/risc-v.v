\m5_TLV_version 1d: tl-x.org
\m5

\SV
   m5_makerchip_module

\TLV
   $reset = *reset;

   |fetch
      @0
         // Program Counter
         $pc[31:0] = $reset ? 32'd0 :
                     (>>1$pc[31:0] + 32'd4);

      @1
         // Instruction Memory Address
         $imem_addr[2:0] = $pc[4:2];

         // Instruction Memory
         $instr[31:0] =
            ($imem_addr == 3'd0) ? 32'h00500093 :
            ($imem_addr == 3'd1) ? 32'h00A00113 :
            ($imem_addr == 3'd2) ? 32'h002081B3 :
            ($imem_addr == 3'd3) ? 32'h00018463 :
            ($imem_addr == 3'd4) ? 32'h0000006F :
                                    32'h00000013;

      @2
         // Registered Fetch Outputs
         $fetched_pc[31:0] = $pc;
         $fetched_instr[31:0] = $instr;

      @3
         // Instruction Opcode
         $opcode[6:0] = $fetched_instr[6:0];

         // Instruction Type Identification
         $is_r_type = ($opcode == 7'b0110011);
         $is_i_type = ($opcode == 7'b0010011);
         $is_s_type = ($opcode == 7'b0100011);
         $is_b_type = ($opcode == 7'b1100011);
         $is_u_type = ($opcode == 7'b0110111);
         $is_j_type = ($opcode == 7'b1101111);

      @4
         // Instruction Immediate Generation

         $imm[31:0] =
            $is_i_type ? {{20{$fetched_instr[31]}},
                           $fetched_instr[31:20]} :

            $is_s_type ? {{20{$fetched_instr[31]}},
                           $fetched_instr[31:25],
                           $fetched_instr[11:7]} :

            $is_b_type ? {{19{$fetched_instr[31]}},
                           $fetched_instr[31],
                           $fetched_instr[7],
                           $fetched_instr[30:25],
                           $fetched_instr[11:8],
                           1'b0} :

            $is_u_type ? {$fetched_instr[31:12], 12'b0} :

            $is_j_type ? {{11{$fetched_instr[31]}},
                           $fetched_instr[31],
                           $fetched_instr[19:12],
                           $fetched_instr[20],
                           $fetched_instr[30:21],
                            1'b0} :

                          32'b0;
      @5
         // Instruction Field Extraction

         $rd[4:0]     = $fetched_instr[11:7];
         $rs1[4:0]    = $fetched_instr[19:15];
         $rs2[4:0]    = $fetched_instr[24:20];

         $funct3[2:0] = $fetched_instr[14:12];
         $funct7[6:0] = $fetched_instr[31:25];

      @6
         // RISC-V Instruction Control Decode

         // Register Write Enable
         $reg_write = $is_r_type ||
                      $is_i_type ||
                      $is_u_type ||
                      $is_j_type;

         // ALU Source Selection
         $alu_src = $is_i_type || $is_s_type;

         // Branch and Jump Controls
         $branch = $is_b_type;
         $jump   = $is_j_type;

         // Memory Controls
         $mem_read  = ($opcode == 7'b0000011);
         $mem_write = $is_s_type;

         // ALU Operation Decode
         $alu_op[3:0] =
            ($is_b_type && ($funct3 == 3'b000)) ? 4'b0001 :
            ($is_r_type && ($funct3 == 3'b000) &&
                           $funct7[5])          ? 4'b0001 :
            (($is_r_type || $is_i_type) &&
                           ($funct3 == 3'b000)) ? 4'b0000 :
                                                  4'b1111;
   *passed = *cyc_cnt > 40;
   *failed = 1'b0;

\SV
   endmodule