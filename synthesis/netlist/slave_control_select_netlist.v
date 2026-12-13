/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06
// Date      : Tue Sep  1 16:12:37 2026
/////////////////////////////////////////////////////////////


module slave_control_select ( pclk, presetn, mstr_i, spiswai_i, spi_mode_i, 
        send_data_i, baud_rate_divisor_i, receive_data_o, ss_o, tip_o );
  input [1:0] spi_mode_i;
  input [11:0] baud_rate_divisor_i;
  input pclk, presetn, mstr_i, spiswai_i, send_data_i;
  output receive_data_o, ss_o, tip_o;
  wire   rcv, N18, N37, N76, N77, N78, N79, N80, N81, N82, N83, N84, N85, N86,
         N87, N88, N89, N90, N91, n59, n60, n61, n62, n63, n64, n65, n66, n67,
         n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81,
         n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95,
         n96, n97, n98, n99, n100, n101, n102, n103, n104, n105, n106, n107,
         n108, n109, n110, n111, n112, n113, n114, n115, n116, n117, n118,
         n119, n120, n121, n122, n123, n124, n125, n126, n127, n128, n129,
         n130, n131, n132, n133, n134, n135, n136, n137, n138, n139, n140,
         n141, n142, n143, n144, n145;
  wire   [15:0] count;

  FD4 ss_o_reg ( .D(N37), .CP(pclk), .SD(presetn), .Q(ss_o), .QN(tip_o) );
  FD4 \count_reg[15]  ( .D(N91), .CP(pclk), .SD(presetn), .Q(count[15]), .QN(
        n144) );
  FD4 \count_reg[14]  ( .D(N90), .CP(pclk), .SD(presetn), .Q(count[14]) );
  FD4 \count_reg[13]  ( .D(N89), .CP(pclk), .SD(presetn), .Q(count[13]) );
  FD4 \count_reg[12]  ( .D(N88), .CP(pclk), .SD(presetn), .Q(count[12]), .QN(
        n140) );
  FD4 \count_reg[11]  ( .D(N87), .CP(pclk), .SD(presetn), .Q(count[11]), .QN(
        n143) );
  FD4 \count_reg[10]  ( .D(N86), .CP(pclk), .SD(presetn), .Q(count[10]) );
  FD4 \count_reg[9]  ( .D(N85), .CP(pclk), .SD(presetn), .Q(count[9]) );
  FD4 \count_reg[8]  ( .D(N84), .CP(pclk), .SD(presetn), .Q(count[8]) );
  FD4 \count_reg[7]  ( .D(N83), .CP(pclk), .SD(presetn), .Q(count[7]) );
  FD4 \count_reg[6]  ( .D(N82), .CP(pclk), .SD(presetn), .Q(count[6]) );
  FD4 \count_reg[5]  ( .D(N81), .CP(pclk), .SD(presetn), .Q(count[5]), .QN(
        n142) );
  FD4 \count_reg[4]  ( .D(N80), .CP(pclk), .SD(presetn), .Q(count[4]), .QN(
        n145) );
  FD4 \count_reg[3]  ( .D(N79), .CP(pclk), .SD(presetn), .Q(count[3]), .QN(
        n141) );
  FD4 \count_reg[2]  ( .D(N78), .CP(pclk), .SD(presetn), .Q(count[2]) );
  FD4 \count_reg[1]  ( .D(N77), .CP(pclk), .SD(presetn), .Q(count[1]) );
  FD4 \count_reg[0]  ( .D(N76), .CP(pclk), .SD(presetn), .Q(count[0]) );
  FD2 rcv_reg ( .D(N18), .CP(pclk), .CD(presetn), .Q(rcv) );
  FD2 receive_data_o_reg ( .D(rcv), .CP(pclk), .CD(presetn), .Q(receive_data_o) );
  OR2P U79 ( .A(baud_rate_divisor_i[1]), .B(baud_rate_divisor_i[0]), .Z(n120)
         );
  OR2P U80 ( .A(n120), .B(baud_rate_divisor_i[2]), .Z(n67) );
  NR2 U81 ( .A(baud_rate_divisor_i[3]), .B(n67), .Z(n62) );
  IVP U82 ( .A(n62), .Z(n59) );
  OR2P U83 ( .A(n59), .B(baud_rate_divisor_i[4]), .Z(n117) );
  ND2 U84 ( .A(baud_rate_divisor_i[4]), .B(n59), .Z(n60) );
  AN2P U85 ( .A(n117), .B(n60), .Z(n74) );
  AN2P U86 ( .A(baud_rate_divisor_i[3]), .B(n67), .Z(n61) );
  NR2 U87 ( .A(n62), .B(n61), .Z(n71) );
  AO4 U88 ( .A(count[7]), .B(n74), .C(count[6]), .D(n71), .Z(n63) );
  IVP U89 ( .A(n63), .Z(n135) );
  ND2 U90 ( .A(baud_rate_divisor_i[1]), .B(baud_rate_divisor_i[0]), .Z(n119)
         );
  NR2 U91 ( .A(count[3]), .B(n119), .Z(n64) );
  AO4 U92 ( .A(n145), .B(n64), .C(baud_rate_divisor_i[1]), .D(n141), .Z(n65)
         );
  ND2 U93 ( .A(n65), .B(n120), .Z(n68) );
  NR2 U94 ( .A(n68), .B(baud_rate_divisor_i[2]), .Z(n70) );
  ND2 U95 ( .A(baud_rate_divisor_i[2]), .B(n120), .Z(n66) );
  ND2 U96 ( .A(n67), .B(n66), .Z(n122) );
  ND2 U97 ( .A(n68), .B(n122), .Z(n69) );
  AO7 U98 ( .A(count[5]), .B(n70), .C(n69), .Z(n73) );
  ND2 U99 ( .A(count[6]), .B(n71), .Z(n72) );
  ND2 U100 ( .A(n73), .B(n72), .Z(n78) );
  NR2 U101 ( .A(count[8]), .B(count[10]), .Z(n128) );
  NR2 U102 ( .A(count[11]), .B(count[14]), .Z(n126) );
  NR4 U103 ( .A(count[15]), .B(count[13]), .C(count[12]), .D(count[9]), .Z(n76) );
  ND2 U104 ( .A(count[7]), .B(n74), .Z(n75) );
  ND4 U105 ( .A(n128), .B(n126), .C(n76), .D(n75), .Z(n77) );
  AO2 U106 ( .A(n135), .B(n78), .C(n117), .D(n77), .Z(n134) );
  NR2 U107 ( .A(spiswai_i), .B(spi_mode_i[1]), .Z(n133) );
  AO3 U108 ( .A(n134), .B(send_data_i), .C(n133), .D(mstr_i), .Z(N37) );
  IVP U109 ( .A(N37), .Z(n116) );
  AO7 U110 ( .A(send_data_i), .B(count[0]), .C(n116), .Z(N76) );
  IVP U111 ( .A(send_data_i), .Z(n131) );
  ND2 U112 ( .A(count[0]), .B(count[1]), .Z(n80) );
  AO3 U113 ( .A(count[0]), .B(count[1]), .C(n131), .D(n80), .Z(n79) );
  ND2 U114 ( .A(n116), .B(n79), .Z(N77) );
  IVP U115 ( .A(n80), .Z(n81) );
  ND2 U116 ( .A(n81), .B(count[2]), .Z(n118) );
  AO3 U117 ( .A(n81), .B(count[2]), .C(n131), .D(n118), .Z(n82) );
  ND2 U118 ( .A(n116), .B(n82), .Z(N78) );
  NR2 U119 ( .A(n141), .B(n118), .Z(n84) );
  AO1P U120 ( .A(n141), .B(n118), .C(n84), .D(send_data_i), .Z(n83) );
  OR2P U121 ( .A(N37), .B(n83), .Z(N79) );
  ND2 U122 ( .A(count[4]), .B(n84), .Z(n86) );
  AO3 U123 ( .A(count[4]), .B(n84), .C(n86), .D(n131), .Z(n85) );
  ND2 U124 ( .A(n116), .B(n85), .Z(N80) );
  NR2 U125 ( .A(n142), .B(n86), .Z(n88) );
  AO1P U126 ( .A(n142), .B(n86), .C(n88), .D(send_data_i), .Z(n87) );
  OR2P U127 ( .A(N37), .B(n87), .Z(N81) );
  ND2 U128 ( .A(count[6]), .B(n88), .Z(n90) );
  AO3 U129 ( .A(count[6]), .B(n88), .C(n90), .D(n131), .Z(n89) );
  ND2 U130 ( .A(n116), .B(n89), .Z(N82) );
  IVP U131 ( .A(n90), .Z(n91) );
  ND2 U132 ( .A(count[7]), .B(n91), .Z(n93) );
  AO3 U133 ( .A(count[7]), .B(n91), .C(n93), .D(n131), .Z(n92) );
  ND2 U134 ( .A(n116), .B(n92), .Z(N83) );
  IVP U135 ( .A(n93), .Z(n94) );
  ND2 U136 ( .A(count[8]), .B(n94), .Z(n96) );
  AO3 U137 ( .A(count[8]), .B(n94), .C(n96), .D(n131), .Z(n95) );
  ND2 U138 ( .A(n116), .B(n95), .Z(N84) );
  IVP U139 ( .A(n96), .Z(n97) );
  ND2 U140 ( .A(count[9]), .B(n97), .Z(n99) );
  AO3 U141 ( .A(count[9]), .B(n97), .C(n99), .D(n131), .Z(n98) );
  ND2 U142 ( .A(n116), .B(n98), .Z(N85) );
  IVP U143 ( .A(n99), .Z(n100) );
  ND2 U144 ( .A(count[10]), .B(n100), .Z(n102) );
  AO3 U145 ( .A(count[10]), .B(n100), .C(n102), .D(n131), .Z(n101) );
  ND2 U146 ( .A(n116), .B(n101), .Z(N86) );
  NR2 U147 ( .A(n143), .B(n102), .Z(n104) );
  AO1P U148 ( .A(n143), .B(n102), .C(n104), .D(send_data_i), .Z(n103) );
  OR2P U149 ( .A(N37), .B(n103), .Z(N87) );
  IVP U150 ( .A(n104), .Z(n105) );
  NR2 U151 ( .A(n140), .B(n105), .Z(n107) );
  AO1P U152 ( .A(n140), .B(n105), .C(n107), .D(send_data_i), .Z(n106) );
  OR2P U153 ( .A(N37), .B(n106), .Z(N88) );
  ND2 U154 ( .A(count[13]), .B(n107), .Z(n109) );
  AO3 U155 ( .A(count[13]), .B(n107), .C(n109), .D(n131), .Z(n108) );
  ND2 U156 ( .A(n116), .B(n108), .Z(N89) );
  IVP U157 ( .A(n109), .Z(n110) );
  ND2 U158 ( .A(count[14]), .B(n110), .Z(n112) );
  AO3 U159 ( .A(count[14]), .B(n110), .C(n112), .D(n131), .Z(n111) );
  ND2 U160 ( .A(n116), .B(n111), .Z(N90) );
  IVP U161 ( .A(n112), .Z(n114) );
  ND2 U162 ( .A(count[15]), .B(n114), .Z(n113) );
  AO3 U163 ( .A(count[15]), .B(n114), .C(n131), .D(n113), .Z(n115) );
  ND2 U164 ( .A(n116), .B(n115), .Z(N91) );
  NR2 U165 ( .A(count[14]), .B(n117), .Z(n139) );
  NR2 U166 ( .A(n140), .B(n143), .Z(n125) );
  IVP U167 ( .A(n118), .Z(n124) );
  ND2 U168 ( .A(n120), .B(n119), .Z(n121) );
  AO2 U169 ( .A(n142), .B(n122), .C(n145), .D(n121), .Z(n123) );
  AO3 U170 ( .A(n126), .B(n125), .C(n124), .D(n123), .Z(n138) );
  AO4 U171 ( .A(baud_rate_divisor_i[0]), .B(count[3]), .C(count[8]), .D(n144), 
        .Z(n130) );
  AN2P U172 ( .A(count[9]), .B(count[10]), .Z(n127) );
  AO4 U173 ( .A(n128), .B(n127), .C(count[13]), .D(n140), .Z(n129) );
  AO1P U174 ( .A(count[13]), .B(n144), .C(n130), .D(n129), .Z(n132) );
  ND4 U175 ( .A(n133), .B(mstr_i), .C(n132), .D(n131), .Z(n137) );
  ND2 U176 ( .A(n135), .B(n134), .Z(n136) );
  NR4 U177 ( .A(n139), .B(n138), .C(n137), .D(n136), .Z(N18) );
endmodule

