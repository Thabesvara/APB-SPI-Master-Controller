/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06
// Date      : Tue Sep  1 16:15:13 2026
/////////////////////////////////////////////////////////////


module apb_slave_interface ( pclk, presetn, paddr_i, pwrite_i, psel_i, 
        penable_i, pwdata_i, ss_i, miso_data_i, receive_data_i, tip_i, 
        prdata_o, mstr_o, cpol_o, cpha_o, lsbfe_o, spiswai_o, sppr_o, spr_o, 
        spi_interrupt_request_o, pready_o, pslverr_o, send_data_o, mosi_data_o, 
        spi_mode_o );
  input [2:0] paddr_i;
  input [7:0] pwdata_i;
  input [7:0] miso_data_i;
  output [7:0] prdata_o;
  output [2:0] sppr_o;
  output [2:0] spr_o;
  output [7:0] mosi_data_o;
  output [1:0] spi_mode_o;
  input pclk, presetn, pwrite_i, psel_i, penable_i, ss_i, receive_data_i,
         tip_i;
  output mstr_o, cpol_o, cpha_o, lsbfe_o, spiswai_o, spi_interrupt_request_o,
         pready_o, pslverr_o, send_data_o;
  wire   \ns1[1] , spi_cr1_1, spi_cr2_0, N96, N97, N98, N99, N100, N101, N102,
         N103, n131, n132, n133, n134, n135, n136, n137, n138, n139, n140,
         n141, n142, n143, n144, n145, n146, n147, n148, n149, n150, n151,
         n152, n153, n154, n155, n156, n157, n159, n160, n161, n162, n163,
         n164, n165, n166, n167, n168, n169, n170, n171, n172, n173, n174,
         n175, n176, n177, n178, n179, n180, n181, n182, n183, n184, n185,
         n186, n187, n188, n189, n190, n191, n192, n193, n194, n195, n196,
         n197, n198, n199, n200, n201, n202, n203, n204, n205, n206, n207,
         n208, n209, n210, n211, n212, n213, n214, n215, n216, n217, n218,
         n219, n220, n221, n222, n223, n224, n225, n226, n227, n228, n229,
         n230, n231, n232, n233, n234, n235, n236, n237, n238, n239, n240,
         n241, n242, n243, n244, n245, n246, n247, n248, n249, n250, n251,
         n252, n253, n254, n255, n256, n257, n258, n259, n260, n261, n262,
         n263, n264, n265, n266, n267, n268, n269, n270, n271, n272, n273,
         n274, n275, n276, n277, n278, n279, n280, n281, n282;
  wire   [1:0] state;
  wire   [7:5] spi_cr1;
  wire   [7:2] spi_cr2;
  wire   [7:0] spi_dr;
  wire   [1:0] SPI_state;
  assign spi_mode_o[1] = 1'b0;
  assign spiswai_o = 1'b0;
  assign spi_mode_o[0] = SPI_state[0];

  FD2 \state_reg[0]  ( .D(n159), .CP(pclk), .CD(presetn), .Q(state[0]) );
  FD2 \state_reg[1]  ( .D(\ns1[1] ), .CP(pclk), .CD(presetn), .Q(state[1]), 
        .QN(n281) );
  FD2 \spi_dr_reg[0]  ( .D(N96), .CP(pclk), .CD(presetn), .Q(spi_dr[0]), .QN(
        n279) );
  FD2 \spi_dr_reg[1]  ( .D(N97), .CP(pclk), .CD(presetn), .Q(spi_dr[1]) );
  FD2 \spi_dr_reg[2]  ( .D(N98), .CP(pclk), .CD(presetn), .Q(spi_dr[2]) );
  FD2 \spi_dr_reg[3]  ( .D(N99), .CP(pclk), .CD(presetn), .Q(spi_dr[3]), .QN(
        n278) );
  FD2 \spi_dr_reg[4]  ( .D(N100), .CP(pclk), .CD(presetn), .Q(spi_dr[4]) );
  FD2 \spi_dr_reg[5]  ( .D(N101), .CP(pclk), .CD(presetn), .Q(spi_dr[5]), .QN(
        n280) );
  FD2 \spi_dr_reg[6]  ( .D(N102), .CP(pclk), .CD(presetn), .Q(spi_dr[6]) );
  FD2 \spi_dr_reg[7]  ( .D(N103), .CP(pclk), .CD(presetn), .Q(spi_dr[7]), .QN(
        n277) );
  FD2 \mosi_data_o_reg[7]  ( .D(n157), .CP(pclk), .CD(presetn), .Q(
        mosi_data_o[7]) );
  FD2 \mosi_data_o_reg[6]  ( .D(n156), .CP(pclk), .CD(presetn), .Q(
        mosi_data_o[6]) );
  FD2 \mosi_data_o_reg[5]  ( .D(n155), .CP(pclk), .CD(presetn), .Q(
        mosi_data_o[5]) );
  FD2 \mosi_data_o_reg[4]  ( .D(n154), .CP(pclk), .CD(presetn), .Q(
        mosi_data_o[4]) );
  FD2 \mosi_data_o_reg[3]  ( .D(n153), .CP(pclk), .CD(presetn), .Q(
        mosi_data_o[3]) );
  FD2 \mosi_data_o_reg[2]  ( .D(n152), .CP(pclk), .CD(presetn), .Q(
        mosi_data_o[2]) );
  FD2 \mosi_data_o_reg[1]  ( .D(n151), .CP(pclk), .CD(presetn), .Q(
        mosi_data_o[1]) );
  FD2 \mosi_data_o_reg[0]  ( .D(n150), .CP(pclk), .CD(presetn), .Q(
        mosi_data_o[0]) );
  FD2 \spi_cr1_reg[7]  ( .D(n149), .CP(pclk), .CD(presetn), .Q(spi_cr1[7]), 
        .QN(n276) );
  FD2 \spi_cr1_reg[6]  ( .D(n148), .CP(pclk), .CD(presetn), .Q(spi_cr1[6]) );
  FD2 \spi_cr1_reg[5]  ( .D(n147), .CP(pclk), .CD(presetn), .Q(spi_cr1[5]), 
        .QN(n282) );
  FD2 \spi_cr1_reg[4]  ( .D(n146), .CP(pclk), .CD(presetn), .Q(mstr_o) );
  FD2 \spi_cr1_reg[3]  ( .D(n145), .CP(pclk), .CD(presetn), .Q(cpol_o) );
  FD2 \spi_cr1_reg[1]  ( .D(n144), .CP(pclk), .CD(presetn), .Q(spi_cr1_1) );
  FD2 \spi_cr1_reg[0]  ( .D(n143), .CP(pclk), .CD(presetn), .Q(lsbfe_o) );
  FD2 \spi_cr2_reg[4]  ( .D(n142), .CP(pclk), .CD(presetn), .Q(spi_cr2[4]) );
  FD2 \spi_cr2_reg[3]  ( .D(n141), .CP(pclk), .CD(presetn), .Q(spi_cr2[3]) );
  FD2 \spi_cr2_reg[2]  ( .D(n140), .CP(pclk), .CD(presetn), .Q(spi_cr2[2]) );
  FD2 \spi_cr2_reg[0]  ( .D(n139), .CP(pclk), .CD(presetn), .Q(spi_cr2_0) );
  FD2 \spi_br_reg[6]  ( .D(n138), .CP(pclk), .CD(presetn), .Q(sppr_o[2]) );
  FD2 \spi_br_reg[5]  ( .D(n137), .CP(pclk), .CD(presetn), .Q(sppr_o[1]) );
  FD2 \spi_br_reg[4]  ( .D(n136), .CP(pclk), .CD(presetn), .Q(sppr_o[0]) );
  FD2 \spi_br_reg[2]  ( .D(n135), .CP(pclk), .CD(presetn), .Q(spr_o[2]) );
  FD2 \spi_br_reg[1]  ( .D(n134), .CP(pclk), .CD(presetn), .Q(spr_o[1]) );
  FD2 \spi_br_reg[0]  ( .D(n133), .CP(pclk), .CD(presetn), .Q(spr_o[0]) );
  FD2 send_data_o_reg ( .D(n132), .CP(pclk), .CD(presetn), .Q(send_data_o) );
  FD4 \spi_cr1_reg[2]  ( .D(n131), .CP(pclk), .SD(presetn), .Q(cpha_o) );
  FD2 \SPI_state_reg[0]  ( .D(1'b1), .CP(pclk), .CD(presetn), .Q(SPI_state[0])
         );
  NR2 U178 ( .A(state[0]), .B(n281), .Z(pready_o) );
  EO1 U179 ( .A(spi_dr[1]), .B(pwdata_i[1]), .C(pwdata_i[1]), .D(spi_dr[1]), 
        .Z(n167) );
  EO1 U180 ( .A(spi_dr[6]), .B(pwdata_i[6]), .C(pwdata_i[6]), .D(spi_dr[6]), 
        .Z(n166) );
  EO1 U181 ( .A(spi_dr[4]), .B(pwdata_i[4]), .C(pwdata_i[4]), .D(spi_dr[4]), 
        .Z(n165) );
  IVP U182 ( .A(pwdata_i[5]), .Z(n269) );
  AO2 U183 ( .A(spi_dr[5]), .B(pwdata_i[5]), .C(n269), .D(n280), .Z(n161) );
  NR2 U184 ( .A(pwdata_i[7]), .B(n277), .Z(n160) );
  AO1P U185 ( .A(pwdata_i[7]), .B(n277), .C(n161), .D(n160), .Z(n163) );
  ND2 U186 ( .A(pwdata_i[3]), .B(n278), .Z(n162) );
  AO3 U187 ( .A(pwdata_i[3]), .B(n278), .C(n163), .D(n162), .Z(n164) );
  NR4 U188 ( .A(n167), .B(n166), .C(n165), .D(n164), .Z(n183) );
  EO1 U189 ( .A(spi_dr[6]), .B(miso_data_i[6]), .C(miso_data_i[6]), .D(
        spi_dr[6]), .Z(n169) );
  NR2 U190 ( .A(miso_data_i[7]), .B(n277), .Z(n168) );
  AO1P U191 ( .A(miso_data_i[7]), .B(n277), .C(n169), .D(n168), .Z(n179) );
  EO1 U192 ( .A(spi_dr[4]), .B(miso_data_i[4]), .C(miso_data_i[4]), .D(
        spi_dr[4]), .Z(n171) );
  NR2 U193 ( .A(miso_data_i[5]), .B(n280), .Z(n170) );
  AO1P U194 ( .A(miso_data_i[5]), .B(n280), .C(n171), .D(n170), .Z(n178) );
  EO1 U195 ( .A(spi_dr[2]), .B(miso_data_i[2]), .C(miso_data_i[2]), .D(
        spi_dr[2]), .Z(n173) );
  NR2 U196 ( .A(miso_data_i[3]), .B(n278), .Z(n172) );
  AO1P U197 ( .A(miso_data_i[3]), .B(n278), .C(n173), .D(n172), .Z(n177) );
  EO1 U198 ( .A(spi_dr[1]), .B(miso_data_i[1]), .C(miso_data_i[1]), .D(
        spi_dr[1]), .Z(n175) );
  NR2 U199 ( .A(miso_data_i[0]), .B(n279), .Z(n174) );
  AO1P U200 ( .A(miso_data_i[0]), .B(n279), .C(n175), .D(n174), .Z(n176) );
  ND4 U201 ( .A(n179), .B(n178), .C(n177), .D(n176), .Z(n182) );
  IVP U202 ( .A(pwdata_i[2]), .Z(n274) );
  EO1 U203 ( .A(spi_dr[2]), .B(n274), .C(n274), .D(spi_dr[2]), .Z(n181) );
  EO1 U204 ( .A(pwdata_i[0]), .B(n279), .C(n279), .D(pwdata_i[0]), .Z(n180) );
  ND4 U205 ( .A(n183), .B(n182), .C(n181), .D(n180), .Z(n187) );
  IVP U206 ( .A(n187), .Z(n266) );
  AO4 U207 ( .A(n187), .B(spi_dr[6]), .C(mosi_data_o[6]), .D(n266), .Z(n184)
         );
  IVP U208 ( .A(n184), .Z(n156) );
  AO4 U209 ( .A(n187), .B(spi_dr[4]), .C(mosi_data_o[4]), .D(n266), .Z(n185)
         );
  IVP U210 ( .A(n185), .Z(n154) );
  AO4 U211 ( .A(n187), .B(spi_dr[2]), .C(mosi_data_o[2]), .D(n266), .Z(n186)
         );
  IVP U212 ( .A(n186), .Z(n152) );
  AO4 U213 ( .A(n187), .B(spi_dr[1]), .C(mosi_data_o[1]), .D(n266), .Z(n188)
         );
  IVP U214 ( .A(n188), .Z(n151) );
  ND2 U215 ( .A(pready_o), .B(pwrite_i), .Z(n271) );
  IVP U216 ( .A(n271), .Z(n241) );
  NR2 U217 ( .A(paddr_i[2]), .B(paddr_i[0]), .Z(n199) );
  IVP U218 ( .A(paddr_i[1]), .Z(n227) );
  ND2 U219 ( .A(n199), .B(n227), .Z(n222) );
  IVP U220 ( .A(n222), .Z(n236) );
  ND2 U221 ( .A(n241), .B(n236), .Z(n267) );
  IVP U222 ( .A(n267), .Z(n275) );
  AO4 U223 ( .A(n267), .B(pwdata_i[6]), .C(spi_cr1[6]), .D(n275), .Z(n189) );
  IVP U224 ( .A(n189), .Z(n148) );
  AO4 U225 ( .A(n267), .B(pwdata_i[4]), .C(mstr_o), .D(n275), .Z(n190) );
  IVP U226 ( .A(n190), .Z(n146) );
  AO4 U227 ( .A(n267), .B(pwdata_i[3]), .C(cpol_o), .D(n275), .Z(n191) );
  IVP U228 ( .A(n191), .Z(n145) );
  AO4 U229 ( .A(n267), .B(pwdata_i[1]), .C(spi_cr1_1), .D(n275), .Z(n192) );
  IVP U230 ( .A(n192), .Z(n144) );
  AO4 U231 ( .A(n267), .B(pwdata_i[0]), .C(lsbfe_o), .D(n275), .Z(n193) );
  IVP U232 ( .A(n193), .Z(n143) );
  IVP U233 ( .A(paddr_i[0]), .Z(n194) );
  NR2 U234 ( .A(n194), .B(paddr_i[2]), .Z(n220) );
  IVP U235 ( .A(n220), .Z(n226) );
  NR2 U236 ( .A(paddr_i[1]), .B(n226), .Z(n218) );
  ND2 U237 ( .A(n241), .B(n218), .Z(n197) );
  IVP U238 ( .A(n197), .Z(n268) );
  AO4 U239 ( .A(n197), .B(pwdata_i[4]), .C(spi_cr2[4]), .D(n268), .Z(n195) );
  IVP U240 ( .A(n195), .Z(n142) );
  AO4 U241 ( .A(n197), .B(pwdata_i[3]), .C(spi_cr2[3]), .D(n268), .Z(n196) );
  IVP U242 ( .A(n196), .Z(n141) );
  AO4 U243 ( .A(n197), .B(pwdata_i[0]), .C(spi_cr2_0), .D(n268), .Z(n198) );
  IVP U244 ( .A(n198), .Z(n139) );
  AN2P U245 ( .A(paddr_i[1]), .B(n199), .Z(n231) );
  ND2 U246 ( .A(n241), .B(n231), .Z(n203) );
  IVP U247 ( .A(n203), .Z(n270) );
  AO4 U248 ( .A(n203), .B(pwdata_i[6]), .C(sppr_o[2]), .D(n270), .Z(n200) );
  IVP U249 ( .A(n200), .Z(n138) );
  AO4 U250 ( .A(n203), .B(pwdata_i[4]), .C(sppr_o[0]), .D(n270), .Z(n201) );
  IVP U251 ( .A(n201), .Z(n136) );
  AO4 U252 ( .A(n203), .B(pwdata_i[1]), .C(spr_o[1]), .D(n270), .Z(n202) );
  IVP U253 ( .A(n202), .Z(n134) );
  AO4 U254 ( .A(n203), .B(pwdata_i[0]), .C(spr_o[0]), .D(n270), .Z(n204) );
  IVP U255 ( .A(n204), .Z(n133) );
  NR2 U256 ( .A(spi_cr1_1), .B(ss_i), .Z(n219) );
  AN3 U257 ( .A(mstr_o), .B(spi_cr2[4]), .C(n219), .Z(n207) );
  NR4 U258 ( .A(spi_dr[0]), .B(spi_dr[6]), .C(spi_dr[2]), .D(spi_dr[1]), .Z(
        n206) );
  NR4 U259 ( .A(spi_dr[7]), .B(spi_dr[5]), .C(spi_dr[4]), .D(spi_dr[3]), .Z(
        n205) );
  ND2 U260 ( .A(n206), .B(n205), .Z(n228) );
  NR2 U261 ( .A(n207), .B(n228), .Z(n208) );
  AO4 U262 ( .A(n276), .B(n208), .C(n282), .D(n228), .Z(
        spi_interrupt_request_o) );
  AN4P U263 ( .A(state[0]), .B(penable_i), .C(psel_i), .D(n281), .Z(\ns1[1] )
         );
  AO2 U264 ( .A(n236), .B(lsbfe_o), .C(n218), .D(spi_cr2_0), .Z(n211) );
  AN3 U265 ( .A(paddr_i[2]), .B(paddr_i[0]), .C(n227), .Z(n242) );
  AO2 U266 ( .A(spi_dr[0]), .B(n242), .C(n231), .D(spr_o[0]), .Z(n210) );
  IVP U267 ( .A(pready_o), .Z(n209) );
  NR2 U268 ( .A(n209), .B(pwrite_i), .Z(n235) );
  IVP U269 ( .A(n235), .Z(n237) );
  AO6 U270 ( .A(n211), .B(n210), .C(n237), .Z(prdata_o[0]) );
  AO2 U271 ( .A(n236), .B(spi_cr1_1), .C(n231), .D(spr_o[1]), .Z(n213) );
  ND2 U272 ( .A(spi_dr[1]), .B(n242), .Z(n212) );
  AO6 U273 ( .A(n213), .B(n212), .C(n237), .Z(prdata_o[1]) );
  AO2 U274 ( .A(n236), .B(cpha_o), .C(n218), .D(spi_cr2[2]), .Z(n215) );
  AO2 U275 ( .A(spi_dr[2]), .B(n242), .C(n231), .D(spr_o[2]), .Z(n214) );
  AO6 U276 ( .A(n215), .B(n214), .C(n237), .Z(prdata_o[2]) );
  AO2 U277 ( .A(n236), .B(cpol_o), .C(n218), .D(spi_cr2[3]), .Z(n217) );
  ND2 U278 ( .A(spi_dr[3]), .B(n242), .Z(n216) );
  AO6 U279 ( .A(n217), .B(n216), .C(n237), .Z(prdata_o[3]) );
  AO2 U280 ( .A(spi_cr2[4]), .B(n218), .C(n231), .D(sppr_o[0]), .Z(n225) );
  ND4 U281 ( .A(n220), .B(spi_cr2[4]), .C(presetn), .D(n219), .Z(n221) );
  ND2 U282 ( .A(n222), .B(n221), .Z(n223) );
  AO2 U283 ( .A(spi_dr[4]), .B(n242), .C(mstr_o), .D(n223), .Z(n224) );
  AO6 U284 ( .A(n225), .B(n224), .C(n237), .Z(prdata_o[4]) );
  AO2 U285 ( .A(n236), .B(spi_cr1[5]), .C(n231), .D(sppr_o[1]), .Z(n230) );
  NR2 U286 ( .A(n227), .B(n226), .Z(n234) );
  ND2 U287 ( .A(presetn), .B(n228), .Z(n240) );
  AO2 U288 ( .A(spi_dr[5]), .B(n242), .C(n234), .D(n240), .Z(n229) );
  AO6 U289 ( .A(n230), .B(n229), .C(n237), .Z(prdata_o[5]) );
  AO2 U290 ( .A(n236), .B(spi_cr1[6]), .C(n231), .D(sppr_o[2]), .Z(n233) );
  ND2 U291 ( .A(spi_dr[6]), .B(n242), .Z(n232) );
  AO6 U292 ( .A(n233), .B(n232), .C(n237), .Z(prdata_o[6]) );
  ND2 U293 ( .A(n235), .B(n234), .Z(n239) );
  AO2 U294 ( .A(spi_dr[7]), .B(n242), .C(n236), .D(spi_cr1[7]), .Z(n238) );
  AO4 U295 ( .A(n240), .B(n239), .C(n238), .D(n237), .Z(prdata_o[7]) );
  NR2 U296 ( .A(n241), .B(n266), .Z(n273) );
  AN2P U297 ( .A(n273), .B(receive_data_i), .Z(n259) );
  AN2P U298 ( .A(n241), .B(n242), .Z(n258) );
  AO2 U299 ( .A(miso_data_i[0]), .B(n259), .C(pwdata_i[0]), .D(n258), .Z(n245)
         );
  IVP U300 ( .A(n273), .Z(n243) );
  AO4 U301 ( .A(receive_data_i), .B(n243), .C(n242), .D(n271), .Z(n260) );
  ND2 U302 ( .A(spi_dr[0]), .B(n260), .Z(n244) );
  ND2 U303 ( .A(n245), .B(n244), .Z(N96) );
  AO2 U304 ( .A(miso_data_i[1]), .B(n259), .C(pwdata_i[1]), .D(n258), .Z(n247)
         );
  ND2 U305 ( .A(spi_dr[1]), .B(n260), .Z(n246) );
  ND2 U306 ( .A(n247), .B(n246), .Z(N97) );
  AO2 U307 ( .A(miso_data_i[2]), .B(n259), .C(pwdata_i[2]), .D(n258), .Z(n249)
         );
  ND2 U308 ( .A(spi_dr[2]), .B(n260), .Z(n248) );
  ND2 U309 ( .A(n249), .B(n248), .Z(N98) );
  AO2 U310 ( .A(miso_data_i[3]), .B(n259), .C(pwdata_i[3]), .D(n258), .Z(n251)
         );
  ND2 U311 ( .A(spi_dr[3]), .B(n260), .Z(n250) );
  ND2 U312 ( .A(n251), .B(n250), .Z(N99) );
  AO2 U313 ( .A(miso_data_i[4]), .B(n259), .C(pwdata_i[4]), .D(n258), .Z(n253)
         );
  ND2 U314 ( .A(spi_dr[4]), .B(n260), .Z(n252) );
  ND2 U315 ( .A(n253), .B(n252), .Z(N100) );
  AO2 U316 ( .A(miso_data_i[5]), .B(n259), .C(pwdata_i[5]), .D(n258), .Z(n255)
         );
  ND2 U317 ( .A(spi_dr[5]), .B(n260), .Z(n254) );
  ND2 U318 ( .A(n255), .B(n254), .Z(N101) );
  AO2 U319 ( .A(miso_data_i[6]), .B(n259), .C(pwdata_i[6]), .D(n258), .Z(n257)
         );
  ND2 U320 ( .A(spi_dr[6]), .B(n260), .Z(n256) );
  ND2 U321 ( .A(n257), .B(n256), .Z(N102) );
  AO2 U322 ( .A(miso_data_i[7]), .B(n259), .C(pwdata_i[7]), .D(n258), .Z(n262)
         );
  ND2 U323 ( .A(spi_dr[7]), .B(n260), .Z(n261) );
  ND2 U324 ( .A(n262), .B(n261), .Z(N103) );
  AN2P U325 ( .A(pready_o), .B(tip_i), .Z(pslverr_o) );
  IVP U327 ( .A(psel_i), .Z(n265) );
  NR2 U328 ( .A(penable_i), .B(state[1]), .Z(n263) );
  NR2 U329 ( .A(pready_o), .B(n263), .Z(n264) );
  NR2 U330 ( .A(n265), .B(n264), .Z(n159) );
  EO1 U331 ( .A(n266), .B(n277), .C(mosi_data_o[7]), .D(n266), .Z(n157) );
  EO1 U332 ( .A(n266), .B(n280), .C(mosi_data_o[5]), .D(n266), .Z(n155) );
  EO1 U333 ( .A(n266), .B(n278), .C(mosi_data_o[3]), .D(n266), .Z(n153) );
  EO1 U334 ( .A(n266), .B(n279), .C(mosi_data_o[0]), .D(n266), .Z(n150) );
  EO1 U335 ( .A(n276), .B(n267), .C(n267), .D(pwdata_i[7]), .Z(n149) );
  AO2 U336 ( .A(n275), .B(n269), .C(n282), .D(n267), .Z(n147) );
  EO1 U337 ( .A(n268), .B(n274), .C(spi_cr2[2]), .D(n268), .Z(n140) );
  EO1 U338 ( .A(n270), .B(n269), .C(sppr_o[1]), .D(n270), .Z(n137) );
  EO1 U339 ( .A(n270), .B(n274), .C(spr_o[2]), .D(n270), .Z(n135) );
  NR2 U340 ( .A(send_data_o), .B(n271), .Z(n272) );
  NR2 U341 ( .A(n273), .B(n272), .Z(n132) );
  EO1 U342 ( .A(n275), .B(n274), .C(cpha_o), .D(n275), .Z(n131) );
endmodule

