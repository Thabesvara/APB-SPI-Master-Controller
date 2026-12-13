/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06
// Date      : Tue Sep  1 16:10:23 2026
/////////////////////////////////////////////////////////////


module baudrate_generator ( pclk, presetn, spi_mode_i, spiswai_i, sppr_i, 
        spr_i, cpol_i, cpha_i, ss_i, sclk_o, miso_receive_sclk_o, 
        miso_receive_sclk0_o, mosi_send_sclk_o, mosi_send_sclk0_o, 
        baud_rate_divisor_o );
  input [1:0] spi_mode_i;
  input [2:0] sppr_i;
  input [2:0] spr_i;
  output [11:0] baud_rate_divisor_o;
  input pclk, presetn, spiswai_i, cpol_i, cpha_i, ss_i;
  output sclk_o, miso_receive_sclk_o, miso_receive_sclk0_o, mosi_send_sclk_o,
         mosi_send_sclk0_o;
  wire   N26, N66, N67, N68, N69, N70, N71, N72, N73, N74, N75, N76, N77, n19,
         n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33,
         n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47,
         n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61,
         n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75,
         n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89,
         n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102,
         n103, n104, n105, n106, n107, n108, n109, n110, n111, n112, n113,
         n114, n115, n116, n117, n118, n119, n120, n121, n122, n123, n124,
         n125, n126, n127, n128, n129, n130, n131, n132, n133, n134, n135,
         n136, n137, n138, n139, n140, n141, n142, n143, n144, n145, n146,
         n147, n148, n149, n150, n151, n152, n153, n154, n155, n156, n157,
         n158, n159, n160, n161, n162, n163, n164, n165, n166, n167, n168,
         n169, n170, n171, n172, n173, n174, n175;
  wire   [11:0] count;
  assign baud_rate_divisor_o[0] = 1'b0;

  FD3 sclk_o_reg ( .D(N26), .CP(pclk), .CD(n19), .SD(n20), .Q(sclk_o), .QN(
        n170) );
  FD2 \count_reg[11]  ( .D(N77), .CP(pclk), .CD(presetn), .Q(count[11]) );
  FD2 \count_reg[10]  ( .D(N76), .CP(pclk), .CD(presetn), .Q(count[10]) );
  FD2 \count_reg[9]  ( .D(N75), .CP(pclk), .CD(presetn), .Q(count[9]), .QN(
        n174) );
  FD2 \count_reg[8]  ( .D(N74), .CP(pclk), .CD(presetn), .Q(count[8]), .QN(
        n171) );
  FD2 \count_reg[7]  ( .D(N73), .CP(pclk), .CD(presetn), .Q(count[7]) );
  FD2 \count_reg[6]  ( .D(N72), .CP(pclk), .CD(presetn), .Q(count[6]) );
  FD2 \count_reg[5]  ( .D(N71), .CP(pclk), .CD(presetn), .Q(count[5]), .QN(
        n173) );
  FD2 \count_reg[4]  ( .D(N70), .CP(pclk), .CD(presetn), .Q(count[4]) );
  FD2 \count_reg[3]  ( .D(N69), .CP(pclk), .CD(presetn), .Q(count[3]), .QN(
        n172) );
  FD2 \count_reg[2]  ( .D(N68), .CP(pclk), .CD(presetn), .Q(count[2]), .QN(
        n175) );
  FD2 \count_reg[1]  ( .D(N67), .CP(pclk), .CD(presetn), .Q(count[1]) );
  FD2 \count_reg[0]  ( .D(N66), .CP(pclk), .CD(presetn), .Q(count[0]) );
  FD2 mosi_send_sclk0_o_reg ( .D(n24), .CP(pclk), .CD(presetn), .Q(
        mosi_send_sclk0_o) );
  FD2 mosi_send_sclk_o_reg ( .D(n23), .CP(pclk), .CD(presetn), .Q(
        mosi_send_sclk_o) );
  FD2 miso_receive_sclk0_o_reg ( .D(n22), .CP(pclk), .CD(presetn), .Q(
        miso_receive_sclk0_o) );
  FD2 miso_receive_sclk_o_reg ( .D(n21), .CP(pclk), .CD(presetn), .Q(
        miso_receive_sclk_o) );
  AN2P U49 ( .A(sppr_i[0]), .B(sppr_i[1]), .Z(n26) );
  ND2 U50 ( .A(n26), .B(sppr_i[2]), .Z(n33) );
  AO7 U51 ( .A(n26), .B(sppr_i[2]), .C(n33), .Z(n62) );
  IVP U52 ( .A(spr_i[2]), .Z(n35) );
  NR2 U53 ( .A(spr_i[0]), .B(n35), .Z(n29) );
  ND2 U54 ( .A(spr_i[1]), .B(n29), .Z(n30) );
  IVP U55 ( .A(n33), .Z(n54) );
  ND2 U56 ( .A(spr_i[0]), .B(spr_i[2]), .Z(n27) );
  NR2 U57 ( .A(spr_i[1]), .B(n27), .Z(n45) );
  NR2 U58 ( .A(sppr_i[0]), .B(sppr_i[1]), .Z(n25) );
  NR2 U59 ( .A(n26), .B(n25), .Z(n58) );
  IVP U60 ( .A(spr_i[1]), .Z(n34) );
  NR2 U61 ( .A(n34), .B(n27), .Z(n53) );
  AO2 U62 ( .A(n54), .B(n45), .C(n58), .D(n53), .Z(n28) );
  AO7 U63 ( .A(n62), .B(n30), .C(n28), .Z(baud_rate_divisor_o[9]) );
  ND2 U64 ( .A(n29), .B(n34), .Z(n48) );
  IVP U65 ( .A(n62), .Z(n50) );
  IVP U66 ( .A(sppr_i[0]), .Z(n56) );
  AO2 U67 ( .A(n45), .B(n50), .C(n53), .D(n56), .Z(n32) );
  IVP U68 ( .A(n30), .Z(n44) );
  ND2 U69 ( .A(n44), .B(n58), .Z(n31) );
  AO3 U70 ( .A(n33), .B(n48), .C(n32), .D(n31), .Z(baud_rate_divisor_o[8]) );
  IVP U71 ( .A(spr_i[0]), .Z(n37) );
  ND2 U72 ( .A(n34), .B(n35), .Z(n43) );
  NR2 U73 ( .A(n37), .B(n43), .Z(n59) );
  ND2 U74 ( .A(spr_i[1]), .B(n35), .Z(n36) );
  NR2 U75 ( .A(spr_i[0]), .B(n36), .Z(n57) );
  AO2 U76 ( .A(n54), .B(n59), .C(n50), .D(n57), .Z(n39) );
  NR2 U77 ( .A(n37), .B(n36), .Z(n49) );
  ND2 U78 ( .A(n58), .B(n49), .Z(n38) );
  AO3 U79 ( .A(sppr_i[0]), .B(n48), .C(n39), .D(n38), .Z(
        baud_rate_divisor_o[5]) );
  IVP U80 ( .A(n58), .Z(n42) );
  AO2 U81 ( .A(n57), .B(n54), .C(n45), .D(n56), .Z(n41) );
  ND2 U82 ( .A(n50), .B(n49), .Z(n40) );
  AO3 U83 ( .A(n48), .B(n42), .C(n41), .D(n40), .Z(baud_rate_divisor_o[6]) );
  NR2 U84 ( .A(spr_i[0]), .B(n43), .Z(n55) );
  ND2 U85 ( .A(n56), .B(n55), .Z(n65) );
  IVP U86 ( .A(n65), .Z(baud_rate_divisor_o[1]) );
  AO2 U87 ( .A(n56), .B(n59), .C(n55), .D(n58), .Z(n64) );
  IVP U88 ( .A(n64), .Z(baud_rate_divisor_o[2]) );
  AO2 U89 ( .A(n54), .B(n44), .C(n50), .D(n53), .Z(n82) );
  IVP U90 ( .A(n82), .Z(baud_rate_divisor_o[10]) );
  AO2 U91 ( .A(n49), .B(n54), .C(n44), .D(n56), .Z(n47) );
  ND2 U92 ( .A(n45), .B(n58), .Z(n46) );
  AO3 U93 ( .A(n48), .B(n62), .C(n47), .D(n46), .Z(baud_rate_divisor_o[7]) );
  AO2 U94 ( .A(n55), .B(n54), .C(n49), .D(n56), .Z(n52) );
  AO2 U95 ( .A(n50), .B(n59), .C(n58), .D(n57), .Z(n51) );
  ND2 U96 ( .A(n52), .B(n51), .Z(baud_rate_divisor_o[4]) );
  AN2P U97 ( .A(n54), .B(n53), .Z(baud_rate_divisor_o[11]) );
  IVP U98 ( .A(n55), .Z(n61) );
  AO2 U99 ( .A(n59), .B(n58), .C(n57), .D(n56), .Z(n60) );
  AO7 U100 ( .A(n62), .B(n61), .C(n60), .Z(baud_rate_divisor_o[3]) );
  IVP U102 ( .A(baud_rate_divisor_o[6]), .Z(n141) );
  IVP U103 ( .A(baud_rate_divisor_o[5]), .Z(n123) );
  OR2P U104 ( .A(baud_rate_divisor_o[2]), .B(baud_rate_divisor_o[3]), .Z(n139)
         );
  NR2 U105 ( .A(baud_rate_divisor_o[1]), .B(n139), .Z(n70) );
  IVP U106 ( .A(n70), .Z(n71) );
  NR2 U107 ( .A(baud_rate_divisor_o[4]), .B(n71), .Z(n76) );
  AN2P U108 ( .A(n123), .B(n76), .Z(n81) );
  ND2 U109 ( .A(n141), .B(n81), .Z(n63) );
  NR2 U110 ( .A(baud_rate_divisor_o[7]), .B(n63), .Z(n83) );
  AO6 U111 ( .A(baud_rate_divisor_o[7]), .B(n63), .C(n83), .Z(n95) );
  NR2 U112 ( .A(count[11]), .B(count[10]), .Z(n133) );
  EO1 U113 ( .A(n172), .B(baud_rate_divisor_o[4]), .C(baud_rate_divisor_o[4]), 
        .D(n172), .Z(n129) );
  EO1 U114 ( .A(n64), .B(count[1]), .C(count[1]), .D(n64), .Z(n137) );
  ND2 U115 ( .A(n137), .B(n65), .Z(n67) );
  ND2 U116 ( .A(baud_rate_divisor_o[1]), .B(count[0]), .Z(n66) );
  AO3 U117 ( .A(count[0]), .B(n137), .C(n67), .D(n66), .Z(n69) );
  NR2 U118 ( .A(n70), .B(n129), .Z(n68) );
  AO1P U119 ( .A(n70), .B(n129), .C(n69), .D(n68), .Z(n92) );
  AO2 U120 ( .A(n141), .B(count[5]), .C(n173), .D(baud_rate_divisor_o[6]), .Z(
        n127) );
  IVP U121 ( .A(baud_rate_divisor_o[8]), .Z(n149) );
  EO1 U122 ( .A(n149), .B(count[7]), .C(count[7]), .D(n149), .Z(n147) );
  EO1 U123 ( .A(n123), .B(count[4]), .C(count[4]), .D(n123), .Z(n135) );
  AO7 U124 ( .A(baud_rate_divisor_o[2]), .B(baud_rate_divisor_o[1]), .C(
        baud_rate_divisor_o[3]), .Z(n72) );
  ND2 U125 ( .A(n72), .B(n71), .Z(n73) );
  EN U126 ( .A(n175), .B(n73), .Z(n75) );
  NR2 U127 ( .A(n76), .B(n135), .Z(n74) );
  AO1P U128 ( .A(n76), .B(n135), .C(n75), .D(n74), .Z(n78) );
  ND2 U129 ( .A(n83), .B(n147), .Z(n77) );
  AO3 U130 ( .A(n83), .B(n147), .C(n78), .D(n77), .Z(n80) );
  NR2 U131 ( .A(n81), .B(n127), .Z(n79) );
  AO1P U132 ( .A(n81), .B(n127), .C(n80), .D(n79), .Z(n91) );
  AO2 U133 ( .A(count[9]), .B(n82), .C(baud_rate_divisor_o[10]), .D(n174), .Z(
        n158) );
  ND2 U134 ( .A(n149), .B(n83), .Z(n84) );
  NR2 U135 ( .A(baud_rate_divisor_o[9]), .B(n84), .Z(n88) );
  ND2 U136 ( .A(count[8]), .B(n88), .Z(n89) );
  ND2 U137 ( .A(baud_rate_divisor_o[9]), .B(n84), .Z(n86) );
  ND2 U138 ( .A(count[8]), .B(n86), .Z(n85) );
  AO3 U139 ( .A(count[8]), .B(n86), .C(n158), .D(n85), .Z(n87) );
  AO4 U140 ( .A(n158), .B(n89), .C(n88), .D(n87), .Z(n90) );
  ND4 U141 ( .A(n133), .B(n92), .C(n91), .D(n90), .Z(n94) );
  NR2 U142 ( .A(count[6]), .B(n95), .Z(n93) );
  AO1P U143 ( .A(count[6]), .B(n95), .C(n94), .D(n93), .Z(n119) );
  OR3 U144 ( .A(ss_i), .B(spiswai_i), .C(spi_mode_i[1]), .Z(n120) );
  NR3 U145 ( .A(count[0]), .B(n119), .C(n120), .Z(N66) );
  AN2P U146 ( .A(count[0]), .B(count[1]), .Z(n97) );
  NR2 U147 ( .A(count[0]), .B(count[1]), .Z(n96) );
  NR4 U148 ( .A(n97), .B(n119), .C(n96), .D(n120), .Z(N67) );
  AN2P U149 ( .A(count[2]), .B(n97), .Z(n99) );
  NR2 U150 ( .A(count[2]), .B(n97), .Z(n98) );
  NR4 U151 ( .A(n99), .B(n119), .C(n98), .D(n120), .Z(N68) );
  AN2P U152 ( .A(count[3]), .B(n99), .Z(n101) );
  NR2 U153 ( .A(count[3]), .B(n99), .Z(n100) );
  NR4 U154 ( .A(n101), .B(n119), .C(n100), .D(n120), .Z(N69) );
  ND2 U155 ( .A(count[4]), .B(n101), .Z(n103) );
  IVP U156 ( .A(n103), .Z(n104) );
  NR2 U157 ( .A(count[4]), .B(n101), .Z(n102) );
  NR4 U158 ( .A(n104), .B(n119), .C(n102), .D(n120), .Z(N70) );
  NR2 U159 ( .A(n173), .B(n103), .Z(n106) );
  NR2 U160 ( .A(count[5]), .B(n104), .Z(n105) );
  NR4 U161 ( .A(n106), .B(n119), .C(n105), .D(n120), .Z(N71) );
  AN2P U162 ( .A(count[6]), .B(n106), .Z(n108) );
  NR2 U163 ( .A(count[6]), .B(n106), .Z(n107) );
  NR4 U164 ( .A(n108), .B(n119), .C(n107), .D(n120), .Z(N72) );
  AN2P U165 ( .A(count[7]), .B(n108), .Z(n110) );
  NR2 U166 ( .A(count[7]), .B(n108), .Z(n109) );
  NR4 U167 ( .A(n110), .B(n119), .C(n109), .D(n120), .Z(N73) );
  ND2 U168 ( .A(count[8]), .B(n110), .Z(n112) );
  IVP U169 ( .A(n112), .Z(n113) );
  NR2 U170 ( .A(count[8]), .B(n110), .Z(n111) );
  NR4 U171 ( .A(n113), .B(n119), .C(n111), .D(n120), .Z(N74) );
  NR2 U172 ( .A(n174), .B(n112), .Z(n115) );
  NR2 U173 ( .A(count[9]), .B(n113), .Z(n114) );
  NR4 U174 ( .A(n115), .B(n119), .C(n114), .D(n120), .Z(N75) );
  AN2P U175 ( .A(count[10]), .B(n115), .Z(n118) );
  NR2 U176 ( .A(count[10]), .B(n115), .Z(n116) );
  NR4 U177 ( .A(n118), .B(n119), .C(n116), .D(n120), .Z(N76) );
  NR2 U178 ( .A(count[11]), .B(n118), .Z(n117) );
  AO1P U179 ( .A(count[11]), .B(n118), .C(n120), .D(n117), .Z(N77) );
  IVP U180 ( .A(cpol_i), .Z(n122) );
  IVP U181 ( .A(n119), .Z(n169) );
  MUX31L U182 ( .D0(sclk_o), .D1(n170), .D2(n122), .A(n169), .B(n120), .Z(N26)
         );
  IVP U183 ( .A(presetn), .Z(n121) );
  ND2 U184 ( .A(cpol_i), .B(n121), .Z(n20) );
  ND2 U185 ( .A(n122), .B(n121), .Z(n19) );
  NR2 U186 ( .A(baud_rate_divisor_o[4]), .B(n139), .Z(n134) );
  AN2P U187 ( .A(n123), .B(n134), .Z(n140) );
  NR2 U188 ( .A(n129), .B(n175), .Z(n124) );
  NR2 U189 ( .A(n139), .B(n124), .Z(n126) );
  NR2 U190 ( .A(n140), .B(n127), .Z(n125) );
  AO1P U191 ( .A(n140), .B(n127), .C(n126), .D(n125), .Z(n162) );
  ND2 U192 ( .A(baud_rate_divisor_o[2]), .B(baud_rate_divisor_o[3]), .Z(n130)
         );
  ND2 U193 ( .A(count[2]), .B(n130), .Z(n128) );
  AO3 U194 ( .A(count[2]), .B(n130), .C(n129), .D(n128), .Z(n138) );
  EO1 U195 ( .A(baud_rate_divisor_o[1]), .B(count[0]), .C(count[0]), .D(
        baud_rate_divisor_o[1]), .Z(n131) );
  AO6 U196 ( .A(n135), .B(n134), .C(n131), .Z(n132) );
  AO3 U197 ( .A(n135), .B(n134), .C(n133), .D(n132), .Z(n136) );
  AO1P U198 ( .A(n139), .B(n138), .C(n137), .D(n136), .Z(n161) );
  ND2 U199 ( .A(n141), .B(n140), .Z(n142) );
  NR2 U200 ( .A(baud_rate_divisor_o[7]), .B(n142), .Z(n148) );
  ND2 U201 ( .A(count[6]), .B(n148), .Z(n146) );
  ND2 U202 ( .A(baud_rate_divisor_o[7]), .B(n142), .Z(n144) );
  ND2 U203 ( .A(count[6]), .B(n144), .Z(n143) );
  AO3 U204 ( .A(count[6]), .B(n144), .C(n147), .D(n143), .Z(n145) );
  AO4 U205 ( .A(n147), .B(n146), .C(n148), .D(n145), .Z(n160) );
  ND2 U206 ( .A(n149), .B(n148), .Z(n150) );
  NR2 U207 ( .A(n150), .B(baud_rate_divisor_o[9]), .Z(n157) );
  IVP U208 ( .A(n150), .Z(n153) );
  AO3 U209 ( .A(baud_rate_divisor_o[10]), .B(baud_rate_divisor_o[11]), .C(
        count[8]), .D(n153), .Z(n151) );
  AO7 U210 ( .A(n153), .B(count[8]), .C(n151), .Z(n154) );
  IVP U211 ( .A(baud_rate_divisor_o[9]), .Z(n152) );
  MUX31L U212 ( .D0(count[8]), .D1(n171), .D2(n154), .A(n153), .B(n152), .Z(
        n156) );
  NR2 U213 ( .A(n158), .B(n157), .Z(n155) );
  AO1P U214 ( .A(n158), .B(n157), .C(n156), .D(n155), .Z(n159) );
  ND4 U215 ( .A(n162), .B(n161), .C(n160), .D(n159), .Z(n164) );
  EO U216 ( .A(cpha_i), .B(cpol_i), .Z(n167) );
  IVP U217 ( .A(n167), .Z(n165) );
  OR3 U218 ( .A(ss_i), .B(n170), .C(n165), .Z(n166) );
  EON1 U219 ( .A(n164), .B(n166), .C(n165), .D(mosi_send_sclk0_o), .Z(n24) );
  NR2 U220 ( .A(ss_i), .B(sclk_o), .Z(n163) );
  ND2 U221 ( .A(n163), .B(n165), .Z(n168) );
  EON1 U222 ( .A(n168), .B(n164), .C(n167), .D(mosi_send_sclk_o), .Z(n23) );
  EON1 U223 ( .A(n169), .B(n166), .C(n165), .D(miso_receive_sclk0_o), .Z(n22)
         );
  EON1 U224 ( .A(n169), .B(n168), .C(n167), .D(miso_receive_sclk_o), .Z(n21)
         );
endmodule

