`timescale 1ns/1ps

module tb_mlp;

    reg clk = 0;
    reg rst = 1;
    reg in_valid = 0;
    reg signed [7:0] x_in = 0;
    wire done;
    wire [3:0] prediction;

    mlp dut (
        .clk(clk),
        .rst(rst),
        .in_valid(in_valid),
        .x_in(x_in),
        .done(done),
        .prediction(prediction)
    );

    // clock generation
    always #5 clk = ~clk;

    // storage for test data and counters
    reg signed [7:0] X [0:319];
    reg [3:0] EXP [0:4];
    integer t, i, errors;

    // main test
    initial begin
        $dumpfile("sim/mlp.vcd"); // waveform
        $dumpvars(0, tb_mlp);
        errors = 0;

        // hold reset for 2 ticks, release
        repeat (2) @(posedge clk);
        @(negedge clk) rst = 0;

        for (t = 0; t < 5; t = t+1) begin
            // feed 64 pixels, one every tick
            for (i = 0; i < 64; i = i+1) begin
                @(negedge clk);
                in_valid = 1;
                x_in = X[t*64 + i];
            end
            @(negedge clk) in_valid = 0;

            // wait for answer, then check it
            @(posedge done);
            #1;
            if (prediction == EXP[t])
                $display("image %0d: got %0d, expected %0d  PASS", t, prediction, EXP[t]);
            else begin
                $display("image %0d: got %0d, expected %0d  FAIL", t, prediction, EXP[t]);
                errors = errors + 1;
            end
        end

        if (errors == 0) 
            $display("ALL 5 TESTS PASSED");
        else 
            $display("%0d TESTS FAILED", errors);
        $finish;
    end

    // data, copied from file
    initial begin
        X[0] = 8'sd0;
        X[1] = -8'sd1;
        X[2] = 8'sd2;
        X[3] = 8'sd0;
        X[4] = 8'sd2;
        X[5] = 8'sd4;
        X[6] = 8'sd2;
        X[7] = 8'sd0;
        X[8] = 8'sd0;
        X[9] = -8'sd2;
        X[10] = 8'sd1;
        X[11] = -8'sd7;
        X[12] = -8'sd9;
        X[13] = -8'sd3;
        X[14] = -8'sd2;
        X[15] = -8'sd1;
        X[16] = 8'sd0;
        X[17] = -8'sd3;
        X[18] = 8'sd4;
        X[19] = -8'sd3;
        X[20] = -8'sd2;
        X[21] = -8'sd4;
        X[22] = -8'sd2;
        X[23] = 8'sd0;
        X[24] = 8'sd0;
        X[25] = 8'sd2;
        X[26] = 8'sd4;
        X[27] = 8'sd3;
        X[28] = 8'sd1;
        X[29] = 8'sd5;
        X[30] = 8'sd2;
        X[31] = 8'sd0;
        X[32] = 8'sd0;
        X[33] = -8'sd3;
        X[34] = -8'sd2;
        X[35] = -8'sd6;
        X[36] = -8'sd7;
        X[37] = -8'sd1;
        X[38] = 8'sd6;
        X[39] = 8'sd0;
        X[40] = 8'sd0;
        X[41] = -8'sd1;
        X[42] = -8'sd4;
        X[43] = -8'sd4;
        X[44] = -8'sd5;
        X[45] = 8'sd2;
        X[46] = 8'sd1;
        X[47] = 8'sd0;
        X[48] = 8'sd0;
        X[49] = 8'sd12;
        X[50] = 8'sd5;
        X[51] = -8'sd6;
        X[52] = -8'sd6;
        X[53] = 8'sd4;
        X[54] = -8'sd2;
        X[55] = -8'sd1;
        X[56] = 8'sd0;
        X[57] = -8'sd1;
        X[58] = 8'sd2;
        X[59] = 8'sd2;
        X[60] = 8'sd3;
        X[61] = -8'sd2;
        X[62] = -8'sd2;
        X[63] = -8'sd1;
        X[64] = 8'sd0;
        X[65] = 8'sd12;
        X[66] = 8'sd9;
        X[67] = 8'sd3;
        X[68] = -8'sd10;
        X[69] = -8'sd4;
        X[70] = -8'sd2;
        X[71] = 8'sd0;
        X[72] = 8'sd0;
        X[73] = 8'sd10;
        X[74] = 8'sd4;
        X[75] = 8'sd3;
        X[76] = -8'sd4;
        X[77] = -8'sd5;
        X[78] = -8'sd2;
        X[79] = -8'sd1;
        X[80] = 8'sd0;
        X[81] = 8'sd12;
        X[82] = 8'sd0;
        X[83] = 8'sd4;
        X[84] = 8'sd1;
        X[85] = -8'sd5;
        X[86] = -8'sd2;
        X[87] = 8'sd0;
        X[88] = 8'sd0;
        X[89] = -8'sd2;
        X[90] = -8'sd4;
        X[91] = 8'sd1;
        X[92] = 8'sd0;
        X[93] = -8'sd5;
        X[94] = -8'sd2;
        X[95] = 8'sd0;
        X[96] = 8'sd0;
        X[97] = -8'sd3;
        X[98] = -8'sd5;
        X[99] = 8'sd4;
        X[100] = -8'sd2;
        X[101] = -8'sd6;
        X[102] = -8'sd3;
        X[103] = 8'sd0;
        X[104] = 8'sd0;
        X[105] = -8'sd2;
        X[106] = -8'sd2;
        X[107] = 8'sd5;
        X[108] = 8'sd1;
        X[109] = -8'sd2;
        X[110] = 8'sd3;
        X[111] = 8'sd0;
        X[112] = 8'sd0;
        X[113] = 8'sd1;
        X[114] = 8'sd4;
        X[115] = 8'sd5;
        X[116] = 8'sd5;
        X[117] = 8'sd5;
        X[118] = 8'sd10;
        X[119] = -8'sd1;
        X[120] = 8'sd0;
        X[121] = 8'sd7;
        X[122] = 8'sd7;
        X[123] = 8'sd3;
        X[124] = -8'sd1;
        X[125] = 8'sd1;
        X[126] = 8'sd1;
        X[127] = -8'sd1;
        X[128] = 8'sd0;
        X[129] = -8'sd1;
        X[130] = -8'sd3;
        X[131] = 8'sd1;
        X[132] = 8'sd1;
        X[133] = -8'sd3;
        X[134] = -8'sd2;
        X[135] = 8'sd0;
        X[136] = 8'sd0;
        X[137] = -8'sd2;
        X[138] = -8'sd2;
        X[139] = 8'sd4;
        X[140] = 8'sd3;
        X[141] = -8'sd3;
        X[142] = -8'sd2;
        X[143] = -8'sd1;
        X[144] = 8'sd0;
        X[145] = -8'sd3;
        X[146] = -8'sd3;
        X[147] = 8'sd6;
        X[148] = 8'sd2;
        X[149] = 8'sd0;
        X[150] = 8'sd3;
        X[151] = 8'sd0;
        X[152] = 8'sd0;
        X[153] = -8'sd3;
        X[154] = -8'sd5;
        X[155] = 8'sd5;
        X[156] = 8'sd4;
        X[157] = 8'sd2;
        X[158] = 8'sd0;
        X[159] = 8'sd0;
        X[160] = 8'sd0;
        X[161] = 8'sd0;
        X[162] = 8'sd5;
        X[163] = 8'sd2;
        X[164] = 8'sd1;
        X[165] = -8'sd6;
        X[166] = -8'sd3;
        X[167] = 8'sd0;
        X[168] = 8'sd0;
        X[169] = 8'sd5;
        X[170] = 8'sd3;
        X[171] = -8'sd3;
        X[172] = 8'sd5;
        X[173] = -8'sd5;
        X[174] = -8'sd3;
        X[175] = 8'sd0;
        X[176] = 8'sd0;
        X[177] = -8'sd2;
        X[178] = 8'sd5;
        X[179] = -8'sd5;
        X[180] = 8'sd3;
        X[181] = -8'sd3;
        X[182] = -8'sd3;
        X[183] = -8'sd1;
        X[184] = 8'sd0;
        X[185] = -8'sd1;
        X[186] = -8'sd2;
        X[187] = 8'sd3;
        X[188] = 8'sd1;
        X[189] = -8'sd4;
        X[190] = -8'sd2;
        X[191] = -8'sd1;
        X[192] = 8'sd0;
        X[193] = -8'sd1;
        X[194] = -8'sd2;
        X[195] = 8'sd4;
        X[196] = 8'sd0;
        X[197] = -8'sd3;
        X[198] = -8'sd2;
        X[199] = 8'sd0;
        X[200] = 8'sd0;
        X[201] = -8'sd2;
        X[202] = 8'sd0;
        X[203] = 8'sd4;
        X[204] = 8'sd5;
        X[205] = -8'sd5;
        X[206] = -8'sd2;
        X[207] = -8'sd1;
        X[208] = 8'sd0;
        X[209] = -8'sd3;
        X[210] = 8'sd1;
        X[211] = 8'sd6;
        X[212] = 8'sd3;
        X[213] = -8'sd5;
        X[214] = -8'sd2;
        X[215] = 8'sd0;
        X[216] = 8'sd0;
        X[217] = -8'sd3;
        X[218] = 8'sd3;
        X[219] = 8'sd5;
        X[220] = 8'sd0;
        X[221] = -8'sd5;
        X[222] = -8'sd2;
        X[223] = 8'sd0;
        X[224] = 8'sd0;
        X[225] = -8'sd3;
        X[226] = 8'sd5;
        X[227] = 8'sd4;
        X[228] = -8'sd6;
        X[229] = -8'sd6;
        X[230] = -8'sd3;
        X[231] = 8'sd0;
        X[232] = 8'sd0;
        X[233] = -8'sd2;
        X[234] = 8'sd6;
        X[235] = 8'sd5;
        X[236] = -8'sd5;
        X[237] = -8'sd6;
        X[238] = -8'sd3;
        X[239] = 8'sd0;
        X[240] = 8'sd0;
        X[241] = -8'sd2;
        X[242] = 8'sd2;
        X[243] = 8'sd5;
        X[244] = -8'sd6;
        X[245] = -8'sd6;
        X[246] = -8'sd3;
        X[247] = -8'sd1;
        X[248] = 8'sd0;
        X[249] = -8'sd1;
        X[250] = -8'sd3;
        X[251] = 8'sd1;
        X[252] = -8'sd2;
        X[253] = -8'sd5;
        X[254] = -8'sd2;
        X[255] = -8'sd1;
        X[256] = 8'sd0;
        X[257] = -8'sd1;
        X[258] = 8'sd1;
        X[259] = 8'sd4;
        X[260] = 8'sd1;
        X[261] = 8'sd4;
        X[262] = 8'sd15;
        X[263] = 8'sd3;
        X[264] = 8'sd0;
        X[265] = -8'sd2;
        X[266] = 8'sd3;
        X[267] = -8'sd8;
        X[268] = -8'sd5;
        X[269] = 8'sd4;
        X[270] = 8'sd2;
        X[271] = -8'sd1;
        X[272] = 8'sd0;
        X[273] = -8'sd2;
        X[274] = -8'sd2;
        X[275] = -8'sd5;
        X[276] = 8'sd2;
        X[277] = -8'sd1;
        X[278] = -8'sd2;
        X[279] = 8'sd0;
        X[280] = 8'sd0;
        X[281] = -8'sd3;
        X[282] = -8'sd6;
        X[283] = -8'sd5;
        X[284] = 8'sd2;
        X[285] = -8'sd4;
        X[286] = -8'sd2;
        X[287] = 8'sd0;
        X[288] = 8'sd0;
        X[289] = 8'sd0;
        X[290] = 8'sd1;
        X[291] = 8'sd3;
        X[292] = 8'sd4;
        X[293] = 8'sd2;
        X[294] = -8'sd3;
        X[295] = 8'sd0;
        X[296] = 8'sd0;
        X[297] = 8'sd3;
        X[298] = -8'sd1;
        X[299] = 8'sd5;
        X[300] = -8'sd4;
        X[301] = -8'sd3;
        X[302] = -8'sd2;
        X[303] = 8'sd0;
        X[304] = 8'sd0;
        X[305] = -8'sd2;
        X[306] = -8'sd1;
        X[307] = -8'sd2;
        X[308] = -8'sd7;
        X[309] = -8'sd6;
        X[310] = -8'sd3;
        X[311] = -8'sd1;
        X[312] = 8'sd0;
        X[313] = -8'sd1;
        X[314] = 8'sd3;
        X[315] = -8'sd7;
        X[316] = -8'sd9;
        X[317] = -8'sd5;
        X[318] = -8'sd2;
        X[319] = -8'sd1;
        EXP[0] = 5;
        EXP[1] = 2;
        EXP[2] = 8;
        EXP[3] = 6;
        EXP[4] = 7;
    end

endmodule
