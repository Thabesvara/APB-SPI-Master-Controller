/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06
// Date      : Tue Sep  1 16:13:49 2026
/////////////////////////////////////////////////////////////


module shift_register ( pclk, presetn, ss_i, send_data_i, lsbfe_i, cpha_i, 
        cpol_i, miso_receive_sclk_i, miso_receive_sclk0_i, mosi_send_sclk_i, 
        mosi_send_sclk0_i, data_mosi_i, miso_i, receive_data_i, mosi_o, 
        data_miso_o );
  input [7:0] data_mosi_i;
  output [7:0] data_miso_o;
  input pclk, presetn, ss_i, send_data_i, lsbfe_i, cpha_i, cpol_i,
         miso_receive_sclk_i, miso_receive_sclk0_i, mosi_send_sclk_i,
         mosi_send_sclk0_i, miso_i, receive_data_i;
  output mosi_o;
  wire   n156, n157, n158, n159, n160, n161, n162, n163, n164, n165, n166,
         n167, n168, n169, n170, n171, n172, n173, n174, n175, n176, n177,
         n178, n179, n180, n181, n182, n183, n184, n185, n186, n187, n188,
         n189, n190, n191, n192, n193, n194, n195, n196, n197, n198, n199,
         n200, n201, n202, n203, n204, n205, n206, n207, n208, n209, n210,
         n211, n212, n213, n214, n215, n216, n217, n218, n219, n220, n221,
         n222, n223, n224, n225, n226, n227, n228, n229, n230, n231, n232,
         n233, n234, n235, n236, n237, n238, n239, n240, n241, n242, n243,
         n244, n245, n246, n247, n248, n249, n250, n251, n252, n253, n254,
         n255, n256, n257, n258, n259, n260, n261, n262, n263, n264, n265,
         n266, n267, n268, n269, n270, n271, n272, n273, n274, n275, n276,
         n277, n278, n279, n280, n281, n282, n283, n284, n285, n286, n287,
         n288, n289, n290, n291, n292, n293, n294, n295, n296, n297, n298,
         n299, n300, n301, n302, n303, n304, n305, n306, n307, n308, n309,
         n310, n311, n312, n313, n314, n315, n316, n317, n318, n319, n320,
         n321, n322, n323, n324, n325, n326, n327, n328, n329;
  wire   [7:0] shift_register;
  wire   [7:0] temp_reg;
  wire   [2:0] count;
  wire   [2:0] count1;
  wire   [2:0] count2;
  wire   [2:0] count3;

  FD2 \shift_register_reg[7]  ( .D(n163), .CP(pclk), .CD(presetn), .Q(
        shift_register[7]), .QN(n328) );
  FD2 \shift_register_reg[6]  ( .D(n162), .CP(pclk), .CD(presetn), .Q(
        shift_register[6]) );
  FD2 \shift_register_reg[5]  ( .D(n161), .CP(pclk), .CD(presetn), .Q(
        shift_register[5]) );
  FD2 \shift_register_reg[4]  ( .D(n160), .CP(pclk), .CD(presetn), .Q(
        shift_register[4]) );
  FD2 \shift_register_reg[3]  ( .D(n159), .CP(pclk), .CD(presetn), .Q(
        shift_register[3]) );
  FD2 \shift_register_reg[2]  ( .D(n158), .CP(pclk), .CD(presetn), .Q(
        shift_register[2]) );
  FD2 \shift_register_reg[1]  ( .D(n157), .CP(pclk), .CD(presetn), .Q(
        shift_register[1]), .QN(n329) );
  FD2 \shift_register_reg[0]  ( .D(n156), .CP(pclk), .CD(presetn), .Q(
        shift_register[0]) );
  FD2 \count_reg[0]  ( .D(n166), .CP(pclk), .CD(presetn), .Q(count[0]), .QN(
        n316) );
  FD2 \count_reg[1]  ( .D(n165), .CP(pclk), .CD(presetn), .Q(count[1]), .QN(
        n325) );
  FD2 \count_reg[2]  ( .D(n183), .CP(pclk), .CD(presetn), .Q(count[2]), .QN(
        n327) );
  FD2 mosi_o_reg ( .D(n164), .CP(pclk), .CD(presetn), .Q(mosi_o) );
  FD2 \count2_reg[0]  ( .D(n184), .CP(pclk), .CD(presetn), .Q(count2[0]), .QN(
        n312) );
  FD2 \count2_reg[1]  ( .D(n182), .CP(pclk), .CD(presetn), .Q(count2[1]), .QN(
        n309) );
  FD2 \count2_reg[2]  ( .D(n181), .CP(pclk), .CD(presetn), .Q(count2[2]), .QN(
        n318) );
  FD2 \temp_reg_reg[7]  ( .D(n173), .CP(pclk), .CD(presetn), .Q(temp_reg[7]), 
        .QN(n314) );
  FD2 \temp_reg_reg[5]  ( .D(n175), .CP(pclk), .CD(presetn), .Q(temp_reg[5]), 
        .QN(n324) );
  FD2 \temp_reg_reg[6]  ( .D(n174), .CP(pclk), .CD(presetn), .Q(temp_reg[6]), 
        .QN(n313) );
  FD2 \temp_reg_reg[0]  ( .D(n180), .CP(pclk), .CD(presetn), .Q(temp_reg[0]), 
        .QN(n319) );
  FD2 \temp_reg_reg[2]  ( .D(n178), .CP(pclk), .CD(presetn), .Q(temp_reg[2]), 
        .QN(n321) );
  FD2 \temp_reg_reg[4]  ( .D(n176), .CP(pclk), .CD(presetn), .Q(temp_reg[4]), 
        .QN(n323) );
  FD2 \temp_reg_reg[1]  ( .D(n179), .CP(pclk), .CD(presetn), .Q(temp_reg[1]), 
        .QN(n320) );
  FD2 \temp_reg_reg[3]  ( .D(n177), .CP(pclk), .CD(presetn), .Q(temp_reg[3]), 
        .QN(n322) );
  FD4 \count1_reg[0]  ( .D(n168), .CP(pclk), .SD(presetn), .Q(count1[0]), .QN(
        n315) );
  FD4 \count1_reg[1]  ( .D(n167), .CP(pclk), .SD(presetn), .Q(count1[1]), .QN(
        n326) );
  FD4 \count1_reg[2]  ( .D(n172), .CP(pclk), .SD(presetn), .Q(count1[2]), .QN(
        n311) );
  FD4 \count3_reg[0]  ( .D(n171), .CP(pclk), .SD(presetn), .Q(count3[0]) );
  FD4 \count3_reg[1]  ( .D(n170), .CP(pclk), .SD(presetn), .Q(count3[1]), .QN(
        n317) );
  FD4 \count3_reg[2]  ( .D(n169), .CP(pclk), .SD(presetn), .Q(count3[2]), .QN(
        n310) );
  IVP U195 ( .A(receive_data_i), .Z(n185) );
  NR2 U196 ( .A(n319), .B(n185), .Z(data_miso_o[0]) );
  NR2 U197 ( .A(n320), .B(n185), .Z(data_miso_o[1]) );
  NR2 U198 ( .A(n321), .B(n185), .Z(data_miso_o[2]) );
  NR2 U199 ( .A(n322), .B(n185), .Z(data_miso_o[3]) );
  NR2 U200 ( .A(n323), .B(n185), .Z(data_miso_o[4]) );
  NR2 U201 ( .A(n324), .B(n185), .Z(data_miso_o[5]) );
  NR2 U202 ( .A(n313), .B(n185), .Z(data_miso_o[6]) );
  NR2 U203 ( .A(n314), .B(n185), .Z(data_miso_o[7]) );
  IVP U204 ( .A(lsbfe_i), .Z(n259) );
  NR2 U205 ( .A(n312), .B(n259), .Z(n248) );
  EN U206 ( .A(cpol_i), .B(cpha_i), .Z(n187) );
  IVP U207 ( .A(n187), .Z(n188) );
  AO2 U208 ( .A(n188), .B(miso_receive_sclk0_i), .C(miso_receive_sclk_i), .D(
        n187), .Z(n208) );
  NR2 U209 ( .A(ss_i), .B(n208), .Z(n258) );
  ND2 U210 ( .A(lsbfe_i), .B(n258), .Z(n186) );
  AO2 U211 ( .A(n248), .B(n258), .C(n312), .D(n186), .Z(n184) );
  AO2 U212 ( .A(n188), .B(mosi_send_sclk0_i), .C(mosi_send_sclk_i), .D(n187), 
        .Z(n189) );
  OR2P U213 ( .A(ss_i), .B(n189), .Z(n290) );
  NR2 U214 ( .A(n259), .B(n290), .Z(n269) );
  ND2 U215 ( .A(count[0]), .B(n269), .Z(n284) );
  NR2 U216 ( .A(n325), .B(n284), .Z(n270) );
  EO1 U217 ( .A(count[2]), .B(n270), .C(n270), .D(count[2]), .Z(n183) );
  ND2 U218 ( .A(n258), .B(n248), .Z(n190) );
  NR2 U219 ( .A(n309), .B(n190), .Z(n191) );
  AO6 U220 ( .A(n309), .B(n190), .C(n191), .Z(n182) );
  EO1 U221 ( .A(count2[2]), .B(n191), .C(n191), .D(count2[2]), .Z(n181) );
  NR2 U222 ( .A(count2[1]), .B(count2[2]), .Z(n215) );
  NR2 U223 ( .A(count2[0]), .B(n259), .Z(n240) );
  NR2 U224 ( .A(lsbfe_i), .B(count3[0]), .Z(n257) );
  NR2 U225 ( .A(count3[2]), .B(count3[1]), .Z(n217) );
  AO2 U226 ( .A(n215), .B(n240), .C(n257), .D(n217), .Z(n213) );
  NR2 U227 ( .A(count3[2]), .B(n317), .Z(n226) );
  AO2 U228 ( .A(temp_reg[0]), .B(n217), .C(temp_reg[2]), .D(n226), .Z(n193) );
  NR2 U229 ( .A(count3[1]), .B(n310), .Z(n235) );
  NR2 U230 ( .A(n310), .B(n317), .Z(n251) );
  AO2 U231 ( .A(temp_reg[4]), .B(n235), .C(temp_reg[6]), .D(n251), .Z(n192) );
  ND2 U232 ( .A(n193), .B(n192), .Z(n203) );
  AN2P U233 ( .A(n203), .B(ss_i), .Z(n241) );
  ND2 U234 ( .A(n217), .B(n241), .Z(n212) );
  NR2 U235 ( .A(count2[1]), .B(n318), .Z(n234) );
  NR2 U236 ( .A(n309), .B(n318), .Z(n249) );
  IVP U237 ( .A(n249), .Z(n195) );
  NR2 U238 ( .A(n314), .B(n195), .Z(n194) );
  AO1P U239 ( .A(n234), .B(temp_reg[5]), .C(n194), .D(n312), .Z(n200) );
  NR2 U240 ( .A(count2[2]), .B(n309), .Z(n225) );
  AO2 U241 ( .A(temp_reg[1]), .B(n215), .C(temp_reg[3]), .D(n225), .Z(n199) );
  NR2 U242 ( .A(n195), .B(n313), .Z(n196) );
  AO1P U243 ( .A(n225), .B(temp_reg[2]), .C(count2[0]), .D(n196), .Z(n198) );
  AO2 U244 ( .A(n215), .B(temp_reg[0]), .C(n234), .D(temp_reg[4]), .Z(n197) );
  AO2 U245 ( .A(n200), .B(n199), .C(n198), .D(n197), .Z(n210) );
  ND2 U246 ( .A(count3[0]), .B(n259), .Z(n214) );
  AO2 U247 ( .A(temp_reg[1]), .B(n217), .C(temp_reg[5]), .D(n235), .Z(n202) );
  AO2 U248 ( .A(temp_reg[3]), .B(n226), .C(temp_reg[7]), .D(n251), .Z(n201) );
  ND2 U249 ( .A(n202), .B(n201), .Z(n216) );
  AO4 U250 ( .A(n210), .B(n259), .C(n214), .D(n216), .Z(n206) );
  IVP U251 ( .A(n257), .Z(n204) );
  NR2 U252 ( .A(n204), .B(n203), .Z(n205) );
  NR2 U253 ( .A(n206), .B(n205), .Z(n207) );
  AO2 U254 ( .A(n208), .B(n207), .C(n258), .D(miso_i), .Z(n243) );
  IVP U255 ( .A(n243), .Z(n209) );
  AO6 U256 ( .A(ss_i), .B(n210), .C(n209), .Z(n242) );
  AO6 U257 ( .A(n243), .B(n217), .C(n242), .Z(n218) );
  NR2 U258 ( .A(n213), .B(n218), .Z(n211) );
  AO2 U259 ( .A(n319), .B(n213), .C(n212), .D(n211), .Z(n180) );
  IVP U260 ( .A(n214), .Z(n247) );
  AO2 U261 ( .A(n215), .B(n248), .C(n217), .D(n247), .Z(n221) );
  AN2P U262 ( .A(n216), .B(ss_i), .Z(n250) );
  ND2 U263 ( .A(n217), .B(n250), .Z(n220) );
  NR2 U264 ( .A(n221), .B(n218), .Z(n219) );
  AO2 U265 ( .A(n320), .B(n221), .C(n220), .D(n219), .Z(n179) );
  AO2 U266 ( .A(n225), .B(n240), .C(n257), .D(n226), .Z(n224) );
  ND2 U267 ( .A(n226), .B(n241), .Z(n223) );
  AO6 U268 ( .A(n243), .B(n226), .C(n242), .Z(n227) );
  NR2 U269 ( .A(n224), .B(n227), .Z(n222) );
  AO2 U270 ( .A(n321), .B(n224), .C(n223), .D(n222), .Z(n178) );
  AO2 U271 ( .A(n225), .B(n248), .C(n226), .D(n247), .Z(n230) );
  ND2 U272 ( .A(n226), .B(n250), .Z(n229) );
  NR2 U273 ( .A(n230), .B(n227), .Z(n228) );
  AO2 U274 ( .A(n322), .B(n230), .C(n229), .D(n228), .Z(n177) );
  AO2 U275 ( .A(n234), .B(n240), .C(n257), .D(n235), .Z(n233) );
  ND2 U276 ( .A(n235), .B(n241), .Z(n232) );
  AO6 U277 ( .A(n243), .B(n235), .C(n242), .Z(n236) );
  NR2 U278 ( .A(n233), .B(n236), .Z(n231) );
  AO2 U279 ( .A(n323), .B(n233), .C(n232), .D(n231), .Z(n176) );
  AO2 U280 ( .A(n234), .B(n248), .C(n235), .D(n247), .Z(n239) );
  ND2 U281 ( .A(n235), .B(n250), .Z(n238) );
  NR2 U282 ( .A(n239), .B(n236), .Z(n237) );
  AO2 U283 ( .A(n324), .B(n239), .C(n238), .D(n237), .Z(n175) );
  AO2 U284 ( .A(n249), .B(n240), .C(n257), .D(n251), .Z(n246) );
  ND2 U285 ( .A(n251), .B(n241), .Z(n245) );
  AO6 U286 ( .A(n243), .B(n251), .C(n242), .Z(n252) );
  NR2 U287 ( .A(n246), .B(n252), .Z(n244) );
  AO2 U288 ( .A(n313), .B(n246), .C(n245), .D(n244), .Z(n174) );
  AO2 U289 ( .A(n249), .B(n248), .C(n251), .D(n247), .Z(n255) );
  ND2 U290 ( .A(n251), .B(n250), .Z(n254) );
  NR2 U291 ( .A(n255), .B(n252), .Z(n253) );
  AO2 U292 ( .A(n314), .B(n255), .C(n254), .D(n253), .Z(n173) );
  NR2 U293 ( .A(n290), .B(lsbfe_i), .Z(n271) );
  ND2 U294 ( .A(n271), .B(n315), .Z(n266) );
  NR2 U295 ( .A(count1[1]), .B(n266), .Z(n256) );
  IVP U296 ( .A(n256), .Z(n268) );
  AO2 U297 ( .A(count1[2]), .B(n256), .C(n268), .D(n311), .Z(n172) );
  ND2 U298 ( .A(n257), .B(n258), .Z(n262) );
  ND2 U299 ( .A(n259), .B(n258), .Z(n260) );
  ND2 U300 ( .A(count3[0]), .B(n260), .Z(n261) );
  ND2 U301 ( .A(n262), .B(n261), .Z(n171) );
  NR2 U302 ( .A(count3[1]), .B(n262), .Z(n265) );
  IVP U303 ( .A(n265), .Z(n264) );
  ND2 U304 ( .A(count3[1]), .B(n262), .Z(n263) );
  ND2 U305 ( .A(n264), .B(n263), .Z(n170) );
  AO2 U306 ( .A(count3[2]), .B(n265), .C(n264), .D(n310), .Z(n169) );
  AO7 U307 ( .A(n271), .B(n315), .C(n266), .Z(n168) );
  ND2 U308 ( .A(count1[1]), .B(n266), .Z(n267) );
  ND2 U309 ( .A(n268), .B(n267), .Z(n167) );
  IVP U310 ( .A(n269), .Z(n286) );
  AO2 U311 ( .A(count[0]), .B(n269), .C(n286), .D(n316), .Z(n166) );
  AO6 U312 ( .A(n325), .B(n284), .C(n270), .Z(n165) );
  IVP U313 ( .A(n271), .Z(n293) );
  AO2 U314 ( .A(count1[2]), .B(shift_register[7]), .C(shift_register[3]), .D(
        n311), .Z(n273) );
  AO2 U315 ( .A(count1[2]), .B(shift_register[5]), .C(shift_register[1]), .D(
        n311), .Z(n272) );
  AO2 U316 ( .A(count1[1]), .B(n273), .C(n272), .D(n326), .Z(n277) );
  AO2 U317 ( .A(count1[2]), .B(shift_register[6]), .C(shift_register[2]), .D(
        n311), .Z(n275) );
  AO2 U318 ( .A(count1[2]), .B(shift_register[4]), .C(shift_register[0]), .D(
        n311), .Z(n274) );
  AO2 U319 ( .A(count1[1]), .B(n275), .C(n274), .D(n326), .Z(n276) );
  AO2 U320 ( .A(count1[0]), .B(n277), .C(n276), .D(n315), .Z(n292) );
  AO2 U321 ( .A(count[2]), .B(shift_register[6]), .C(shift_register[2]), .D(
        n327), .Z(n280) );
  ND2 U322 ( .A(count[2]), .B(n328), .Z(n278) );
  AO3 U323 ( .A(shift_register[3]), .B(count[2]), .C(count[0]), .D(n278), .Z(
        n279) );
  AO3 U324 ( .A(count[0]), .B(n280), .C(count[1]), .D(n279), .Z(n289) );
  NR2 U325 ( .A(n329), .B(count[2]), .Z(n281) );
  AO1P U326 ( .A(count[2]), .B(shift_register[5]), .C(n316), .D(n281), .Z(n285) );
  AO2 U327 ( .A(count[2]), .B(shift_register[4]), .C(shift_register[0]), .D(
        n327), .Z(n282) );
  NR2 U328 ( .A(n285), .B(n282), .Z(n283) );
  NR2 U329 ( .A(count[1]), .B(n283), .Z(n287) );
  AO4 U330 ( .A(n287), .B(n286), .C(n285), .D(n284), .Z(n288) );
  AO2 U331 ( .A(mosi_o), .B(n290), .C(n289), .D(n288), .Z(n291) );
  AO7 U332 ( .A(n293), .B(n292), .C(n291), .Z(n164) );
  ND2 U333 ( .A(data_mosi_i[7]), .B(send_data_i), .Z(n294) );
  AO7 U334 ( .A(send_data_i), .B(n328), .C(n294), .Z(n163) );
  IVP U335 ( .A(send_data_i), .Z(n306) );
  ND2 U336 ( .A(shift_register[6]), .B(n306), .Z(n296) );
  ND2 U337 ( .A(send_data_i), .B(data_mosi_i[6]), .Z(n295) );
  ND2 U338 ( .A(n296), .B(n295), .Z(n162) );
  ND2 U339 ( .A(shift_register[5]), .B(n306), .Z(n298) );
  ND2 U340 ( .A(send_data_i), .B(data_mosi_i[5]), .Z(n297) );
  ND2 U341 ( .A(n298), .B(n297), .Z(n161) );
  ND2 U342 ( .A(shift_register[4]), .B(n306), .Z(n300) );
  ND2 U343 ( .A(send_data_i), .B(data_mosi_i[4]), .Z(n299) );
  ND2 U344 ( .A(n300), .B(n299), .Z(n160) );
  ND2 U345 ( .A(shift_register[3]), .B(n306), .Z(n302) );
  ND2 U346 ( .A(send_data_i), .B(data_mosi_i[3]), .Z(n301) );
  ND2 U347 ( .A(n302), .B(n301), .Z(n159) );
  ND2 U348 ( .A(shift_register[2]), .B(n306), .Z(n304) );
  ND2 U349 ( .A(send_data_i), .B(data_mosi_i[2]), .Z(n303) );
  ND2 U350 ( .A(n304), .B(n303), .Z(n158) );
  ND2 U351 ( .A(data_mosi_i[1]), .B(send_data_i), .Z(n305) );
  AO7 U352 ( .A(send_data_i), .B(n329), .C(n305), .Z(n157) );
  ND2 U353 ( .A(shift_register[0]), .B(n306), .Z(n308) );
  ND2 U354 ( .A(send_data_i), .B(data_mosi_i[0]), .Z(n307) );
  ND2 U355 ( .A(n308), .B(n307), .Z(n156) );
endmodule

