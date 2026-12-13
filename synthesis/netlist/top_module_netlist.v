/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06
// Date      : Tue Sep  1 16:16:27 2026
/////////////////////////////////////////////////////////////


module top_module ( pclk, presetn, paddr_i, pwrite_i, psel_i, penable_i, 
        pwdata_i, miso_i, ss_o, sclk_o, spi_interrupt_request_o, mosi_o, 
        prdata_o, pready_o, pslverr_o );
  input [2:0] paddr_i;
  input [7:0] pwdata_i;
  output [7:0] prdata_o;
  input pclk, presetn, pwrite_i, psel_i, penable_i, miso_i;
  output ss_o, sclk_o, spi_interrupt_request_o, mosi_o, pready_o, pslverr_o;
  wire   cpol_i, cpha_i, miso_receive_sclk_o, miso_receive_sclk0_o,
         mosi_send_sclk_o, mstr_i, send_data_i, receive_data_i, lsbfe_i,
         \SCG/N77 , \SCG/N76 , \SCG/N75 , \SCG/N74 , \SCG/N73 , \SCG/N72 ,
         \SCG/N71 , \SCG/N70 , \SCG/N69 , \SCG/N68 , \SCG/N67 , \SCG/N66 ,
         \SCG/N26 , \SLAVE/N91 , \SLAVE/N90 , \SLAVE/N89 , \SLAVE/N88 ,
         \SLAVE/N87 , \SLAVE/N86 , \SLAVE/N85 , \SLAVE/N84 , \SLAVE/N83 ,
         \SLAVE/N82 , \SLAVE/N81 , \SLAVE/N80 , \SLAVE/N79 , \SLAVE/N78 ,
         \SLAVE/N77 , \SLAVE/N76 , \SLAVE/N37 , \SLAVE/N18 , \SLAVE/rcv ,
         \APB_INTERFACE/N103 , \APB_INTERFACE/N102 , \APB_INTERFACE/N101 ,
         \APB_INTERFACE/N100 , \APB_INTERFACE/N99 , \APB_INTERFACE/N98 ,
         \APB_INTERFACE/N97 , \APB_INTERFACE/N96 , \APB_INTERFACE/spi_cr2_0 ,
         \APB_INTERFACE/spi_cr1_1 , \APB_INTERFACE/ns1[1] , n338, n339, n340,
         n341, n342, n343, n344, n345, n346, n347, n348, n349, n350, n351,
         n352, n353, n354, n355, n356, n357, n358, n359, n360, n361, n362,
         n363, n364, n365, n366, n367, n368, n369, n370, n371, n372, n373,
         n374, n375, n376, n377, n378, n379, n380, n381, n382, n383, n384,
         n385, n386, n387, n388, n389, n390, n391, n392, n393, n394, n395,
         n396, n397, n398, n399, n400, n402, n403, n404, n405, n406, n407,
         n408, n409, n410, n411, n412, n413, n414, n415, n416, n417, n418,
         n419, n420, n421, n422, n423, n424, n425, n426, n427, n428, n429,
         n430, n431, n432, n433, n434, n435, n436, n437, n438, n439, n440,
         n441, n442, n443, n444, n445, n446, n447, n448, n449, n450, n451,
         n452, n453, n454, n455, n456, n457, n458, n459, n460, n461, n462,
         n463, n464, n465, n466, n467, n468, n469, n470, n471, n472, n473,
         n474, n475, n476, n477, n478, n479, n480, n481, n482, n483, n484,
         n485, n486, n487, n488, n489, n490, n491, n492, n493, n494, n495,
         n496, n497, n498, n499, n500, n501, n502, n503, n504, n505, n506,
         n507, n508, n509, n510, n511, n512, n513, n514, n515, n516, n517,
         n518, n519, n520, n521, n522, n523, n524, n525, n526, n527, n528,
         n529, n530, n531, n533, n534, n535, n536, n537, n538, n539, n540,
         n541, n542, n543, n544, n545, n546, n547, n548, n549, n550, n551,
         n552, n553, n554, n555, n556, n557, n558, n559, n560, n561, n562,
         n563, n564, n565, n566, n567, n568, n569, n570, n571, n572, n573,
         n574, n575, n576, n577, n578, n579, n580, n581, n582, n583, n584,
         n585, n586, n587, n588, n589, n590, n591, n592, n593, n594, n595,
         n596, n597, n598, n599, n600, n601, n602, n603, n604, n605, n606,
         n607, n608, n609, n610, n611, n612, n613, n614, n615, n616, n617,
         n618, n619, n620, n621, n622, n623, n624, n625, n626, n627, n628,
         n629, n630, n631, n632, n633, n634, n635, n636, n637, n638, n639,
         n640, n641, n642, n643, n644, n645, n646, n647, n648, n649, n650,
         n651, n652, n653, n654, n655, n656, n657, n658, n659, n660, n661,
         n662, n663, n664, n665, n666, n667, n668, n669, n670, n671, n672,
         n673, n674, n675, n676, n677, n678, n679, n680, n681, n682, n683,
         n684, n685, n686, n687, n688, n689, n690, n691, n692, n693, n694,
         n695, n696, n697, n698, n699, n700, n701, n702, n703, n704, n705,
         n706, n707, n708, n709, n710, n711, n712, n713, n714, n715, n716,
         n717, n718, n719, n720, n721, n722, n723, n724, n725, n726, n727,
         n728, n729, n730, n731, n732, n733, n734, n735, n736, n737, n738,
         n739, n740, n741, n742, n743, n744, n745, n746, n747, n748, n749,
         n750, n751, n752, n753, n754, n755, n756, n757, n758, n759, n760,
         n761, n762, n763, n764, n765, n766, n767, n768, n769, n770, n771,
         n772, n773, n774, n775, n776, n777, n778, n779, n780, n781, n782,
         n783, n784, n785, n786, n787, n788, n789, n790, n791, n792, n793,
         n794, n795, n796, n797, n798, n799, n800, n801, n802, n803, n804,
         n805, n806, n807, n808, n809, n810, n811, n812, n813, n814, n815,
         n816, n817, n818, n819, n820, n821, n822, n823, n824, n825, n826,
         n827, n828, n829, n830, n831, n832, n833, n834, n835, n836, n837,
         n838, n839, n840, n841, n842, n843, n844, n845, n846, n847, n848,
         n849, n850, n851, n852, n853, n854, n855, n856, n857, n858, n859,
         n860, n861, n862, n863, n864, n865, n866, n867, n868, n869, n870,
         n871, n872, n873, n874, n875, n876, n877, n878, n879, n880;
  wire   [2:0] sppr_i;
  wire   [2:0] spr_i;
  wire   [7:0] data_mosi_i;
  wire   [11:0] \SCG/count ;
  wire   [15:0] \SLAVE/count ;
  wire   [2:0] \SHIFT_REG/count3 ;
  wire   [2:0] \SHIFT_REG/count2 ;
  wire   [2:0] \SHIFT_REG/count1 ;
  wire   [2:0] \SHIFT_REG/count ;
  wire   [7:0] \SHIFT_REG/temp_reg ;
  wire   [7:0] \SHIFT_REG/shift_register ;
  wire   [7:0] \APB_INTERFACE/spi_dr ;
  wire   [7:2] \APB_INTERFACE/spi_cr2 ;
  wire   [7:5] \APB_INTERFACE/spi_cr1 ;
  wire   [1:0] \APB_INTERFACE/state ;

  FD2 \APB_INTERFACE/state_reg[1]  ( .D(\APB_INTERFACE/ns1[1] ), .CP(pclk), 
        .CD(presetn), .Q(\APB_INTERFACE/state [1]), .QN(n869) );
  FD2 \APB_INTERFACE/state_reg[0]  ( .D(n400), .CP(pclk), .CD(presetn), .Q(
        \APB_INTERFACE/state [0]) );
  FD2 \APB_INTERFACE/spi_dr_reg[7]  ( .D(\APB_INTERFACE/N103 ), .CP(pclk), 
        .CD(presetn), .Q(\APB_INTERFACE/spi_dr [7]), .QN(n834) );
  FD2 \SCG/count_reg[0]  ( .D(\SCG/N66 ), .CP(pclk), .CD(presetn), .Q(
        \SCG/count [0]) );
  FD2 \SCG/count_reg[1]  ( .D(\SCG/N67 ), .CP(pclk), .CD(presetn), .Q(
        \SCG/count [1]) );
  FD2 \SCG/count_reg[2]  ( .D(\SCG/N68 ), .CP(pclk), .CD(presetn), .Q(
        \SCG/count [2]) );
  FD2 \SCG/count_reg[3]  ( .D(\SCG/N69 ), .CP(pclk), .CD(presetn), .Q(
        \SCG/count [3]) );
  FD2 \SCG/count_reg[4]  ( .D(\SCG/N70 ), .CP(pclk), .CD(presetn), .Q(
        \SCG/count [4]) );
  FD2 \SCG/count_reg[5]  ( .D(\SCG/N71 ), .CP(pclk), .CD(presetn), .Q(
        \SCG/count [5]) );
  FD2 \SCG/count_reg[6]  ( .D(\SCG/N72 ), .CP(pclk), .CD(presetn), .Q(
        \SCG/count [6]) );
  FD2 \SCG/count_reg[7]  ( .D(\SCG/N73 ), .CP(pclk), .CD(presetn), .Q(
        \SCG/count [7]) );
  FD2 \SCG/count_reg[8]  ( .D(\SCG/N74 ), .CP(pclk), .CD(presetn), .Q(
        \SCG/count [8]), .QN(n861) );
  FD2 \SCG/count_reg[9]  ( .D(\SCG/N75 ), .CP(pclk), .CD(presetn), .Q(
        \SCG/count [9]) );
  FD2 \SCG/count_reg[10]  ( .D(\SCG/N76 ), .CP(pclk), .CD(presetn), .Q(
        \SCG/count [10]) );
  FD2 \SCG/count_reg[11]  ( .D(\SCG/N77 ), .CP(pclk), .CD(presetn), .Q(
        \SCG/count [11]) );
  FD2 \SCG/mosi_send_sclk0_o_reg  ( .D(n399), .CP(pclk), .CD(presetn), .QN(
        n865) );
  FD2 \SCG/miso_receive_sclk0_o_reg  ( .D(n398), .CP(pclk), .CD(presetn), .Q(
        miso_receive_sclk0_o), .QN(n870) );
  FD2 \SCG/miso_receive_sclk_o_reg  ( .D(n397), .CP(pclk), .CD(presetn), .Q(
        miso_receive_sclk_o), .QN(n847) );
  FD2 \SCG/mosi_send_sclk_o_reg  ( .D(n396), .CP(pclk), .CD(presetn), .Q(
        mosi_send_sclk_o) );
  FD2 \SHIFT_REG/count2_reg[0]  ( .D(n372), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/count2 [0]), .QN(n864) );
  FD2 \SHIFT_REG/count2_reg[1]  ( .D(n371), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/count2 [1]), .QN(n871) );
  FD2 \SHIFT_REG/count2_reg[2]  ( .D(n370), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/count2 [2]), .QN(n842) );
  FD2 \SHIFT_REG/temp_reg_reg[7]  ( .D(n380), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/temp_reg [7]), .QN(n854) );
  FD2 \SHIFT_REG/temp_reg_reg[6]  ( .D(n381), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/temp_reg [6]), .QN(n853) );
  FD2 \SHIFT_REG/temp_reg_reg[0]  ( .D(n387), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/temp_reg [0]), .QN(n841) );
  FD2 \SHIFT_REG/temp_reg_reg[2]  ( .D(n385), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/temp_reg [2]), .QN(n852) );
  FD2 \SHIFT_REG/temp_reg_reg[4]  ( .D(n383), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/temp_reg [4]), .QN(n838) );
  FD2 \SHIFT_REG/temp_reg_reg[1]  ( .D(n386), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/temp_reg [1]), .QN(n858) );
  FD2 \SHIFT_REG/temp_reg_reg[3]  ( .D(n384), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/temp_reg [3]), .QN(n837) );
  FD2 \SHIFT_REG/temp_reg_reg[5]  ( .D(n382), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/temp_reg [5]), .QN(n839) );
  FD2 \SHIFT_REG/count_reg[0]  ( .D(n369), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/count [0]), .QN(n873) );
  FD2 \SHIFT_REG/count_reg[1]  ( .D(n368), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/count [1]), .QN(n866) );
  FD2 \SHIFT_REG/count_reg[2]  ( .D(n373), .CP(pclk), .CD(presetn), .Q(
        \SHIFT_REG/count [2]), .QN(n859) );
  FD2 \SLAVE/rcv_reg  ( .D(\SLAVE/N18 ), .CP(pclk), .CD(presetn), .Q(
        \SLAVE/rcv ) );
  FD2 \SLAVE/receive_data_o_reg  ( .D(\SLAVE/rcv ), .CP(pclk), .CD(presetn), 
        .Q(receive_data_i) );
  FD2 \APB_INTERFACE/spi_dr_reg[0]  ( .D(\APB_INTERFACE/N96 ), .CP(pclk), .CD(
        presetn), .Q(\APB_INTERFACE/spi_dr [0]) );
  FD2 \APB_INTERFACE/spi_dr_reg[1]  ( .D(\APB_INTERFACE/N97 ), .CP(pclk), .CD(
        presetn), .Q(\APB_INTERFACE/spi_dr [1]), .QN(n863) );
  FD2 \APB_INTERFACE/spi_dr_reg[2]  ( .D(\APB_INTERFACE/N98 ), .CP(pclk), .CD(
        presetn), .Q(\APB_INTERFACE/spi_dr [2]) );
  FD2 \APB_INTERFACE/spi_dr_reg[3]  ( .D(\APB_INTERFACE/N99 ), .CP(pclk), .CD(
        presetn), .Q(\APB_INTERFACE/spi_dr [3]), .QN(n862) );
  FD2 \APB_INTERFACE/spi_dr_reg[4]  ( .D(\APB_INTERFACE/N100 ), .CP(pclk), 
        .CD(presetn), .Q(\APB_INTERFACE/spi_dr [4]), .QN(n833) );
  FD2 \APB_INTERFACE/spi_dr_reg[5]  ( .D(\APB_INTERFACE/N101 ), .CP(pclk), 
        .CD(presetn), .Q(\APB_INTERFACE/spi_dr [5]), .QN(n845) );
  FD2 \APB_INTERFACE/spi_dr_reg[6]  ( .D(\APB_INTERFACE/N102 ), .CP(pclk), 
        .CD(presetn), .Q(\APB_INTERFACE/spi_dr [6]), .QN(n844) );
  FD2 \APB_INTERFACE/mosi_data_o_reg[6]  ( .D(n395), .CP(pclk), .CD(presetn), 
        .Q(data_mosi_i[6]) );
  FD2 \APB_INTERFACE/mosi_data_o_reg[5]  ( .D(n394), .CP(pclk), .CD(presetn), 
        .Q(data_mosi_i[5]) );
  FD2 \APB_INTERFACE/mosi_data_o_reg[4]  ( .D(n393), .CP(pclk), .CD(presetn), 
        .Q(data_mosi_i[4]) );
  FD2 \APB_INTERFACE/mosi_data_o_reg[3]  ( .D(n392), .CP(pclk), .CD(presetn), 
        .Q(data_mosi_i[3]) );
  FD2 \APB_INTERFACE/mosi_data_o_reg[2]  ( .D(n391), .CP(pclk), .CD(presetn), 
        .Q(data_mosi_i[2]) );
  FD2 \APB_INTERFACE/mosi_data_o_reg[1]  ( .D(n390), .CP(pclk), .CD(presetn), 
        .Q(data_mosi_i[1]) );
  FD2 \APB_INTERFACE/mosi_data_o_reg[0]  ( .D(n389), .CP(pclk), .CD(presetn), 
        .Q(data_mosi_i[0]) );
  FD2 \APB_INTERFACE/mosi_data_o_reg[7]  ( .D(n388), .CP(pclk), .CD(presetn), 
        .Q(data_mosi_i[7]) );
  FD2 \SHIFT_REG/mosi_o_reg  ( .D(n367), .CP(pclk), .CD(presetn), .Q(mosi_o), 
        .QN(n880) );
  FD2 \APB_INTERFACE/spi_br_reg[1]  ( .D(n364), .CP(pclk), .CD(presetn), .Q(
        spr_i[1]), .QN(n843) );
  FD2 \APB_INTERFACE/spi_br_reg[2]  ( .D(n363), .CP(pclk), .CD(n832), .Q(
        spr_i[2]), .QN(n851) );
  FD2 \APB_INTERFACE/spi_br_reg[4]  ( .D(n362), .CP(pclk), .CD(n832), .Q(
        sppr_i[0]), .QN(n835) );
  FD2 \APB_INTERFACE/spi_br_reg[5]  ( .D(n361), .CP(pclk), .CD(n832), .Q(
        sppr_i[1]), .QN(n868) );
  FD2 \APB_INTERFACE/spi_br_reg[6]  ( .D(n360), .CP(pclk), .CD(n832), .Q(
        sppr_i[2]) );
  FD2 \APB_INTERFACE/spi_br_reg[0]  ( .D(n359), .CP(pclk), .CD(n832), .Q(
        spr_i[0]), .QN(n875) );
  FD2 \APB_INTERFACE/spi_cr2_reg[2]  ( .D(n358), .CP(pclk), .CD(n832), .Q(
        \APB_INTERFACE/spi_cr2 [2]) );
  FD2 \APB_INTERFACE/spi_cr2_reg[3]  ( .D(n357), .CP(pclk), .CD(n832), .Q(
        \APB_INTERFACE/spi_cr2 [3]) );
  FD2 \APB_INTERFACE/spi_cr2_reg[4]  ( .D(n356), .CP(pclk), .CD(n832), .Q(
        \APB_INTERFACE/spi_cr2 [4]), .QN(n876) );
  FD2 \APB_INTERFACE/spi_cr2_reg[0]  ( .D(n355), .CP(pclk), .CD(n832), .Q(
        \APB_INTERFACE/spi_cr2_0 ) );
  FD2 \APB_INTERFACE/spi_cr1_reg[1]  ( .D(n354), .CP(pclk), .CD(n832), .Q(
        \APB_INTERFACE/spi_cr1_1 ) );
  FD2 \APB_INTERFACE/spi_cr1_reg[3]  ( .D(n353), .CP(pclk), .CD(n832), .Q(
        cpol_i), .QN(n840) );
  FD2 \APB_INTERFACE/spi_cr1_reg[4]  ( .D(n352), .CP(pclk), .CD(n832), .Q(
        mstr_i), .QN(n846) );
  FD2 \APB_INTERFACE/spi_cr1_reg[5]  ( .D(n351), .CP(pclk), .CD(presetn), .Q(
        \APB_INTERFACE/spi_cr1 [5]), .QN(n848) );
  FD2 \APB_INTERFACE/spi_cr1_reg[6]  ( .D(n350), .CP(pclk), .CD(presetn), .Q(
        \APB_INTERFACE/spi_cr1 [6]) );
  FD2 \APB_INTERFACE/spi_cr1_reg[7]  ( .D(n349), .CP(pclk), .CD(presetn), .Q(
        \APB_INTERFACE/spi_cr1 [7]), .QN(n877) );
  FD2 \APB_INTERFACE/spi_cr1_reg[0]  ( .D(n348), .CP(pclk), .CD(presetn), .Q(
        lsbfe_i), .QN(n856) );
  FD2 \APB_INTERFACE/send_data_o_reg  ( .D(n347), .CP(pclk), .CD(presetn), .Q(
        send_data_i), .QN(n836) );
  FD2 \SHIFT_REG/shift_register_reg[6]  ( .D(n346), .CP(pclk), .CD(presetn), 
        .Q(\SHIFT_REG/shift_register [6]) );
  FD2 \SHIFT_REG/shift_register_reg[5]  ( .D(n345), .CP(pclk), .CD(presetn), 
        .Q(\SHIFT_REG/shift_register [5]) );
  FD2 \SHIFT_REG/shift_register_reg[4]  ( .D(n344), .CP(pclk), .CD(presetn), 
        .Q(\SHIFT_REG/shift_register [4]) );
  FD2 \SHIFT_REG/shift_register_reg[3]  ( .D(n343), .CP(pclk), .CD(presetn), 
        .Q(\SHIFT_REG/shift_register [3]) );
  FD2 \SHIFT_REG/shift_register_reg[2]  ( .D(n342), .CP(pclk), .CD(presetn), 
        .Q(\SHIFT_REG/shift_register [2]) );
  FD2 \SHIFT_REG/shift_register_reg[1]  ( .D(n341), .CP(pclk), .CD(presetn), 
        .Q(\SHIFT_REG/shift_register [1]) );
  FD2 \SHIFT_REG/shift_register_reg[0]  ( .D(n340), .CP(pclk), .CD(presetn), 
        .Q(\SHIFT_REG/shift_register [0]) );
  FD2 \SHIFT_REG/shift_register_reg[7]  ( .D(n339), .CP(pclk), .CD(presetn), 
        .Q(\SHIFT_REG/shift_register [7]) );
  FD4 \APB_INTERFACE/spi_cr1_reg[2]  ( .D(n338), .CP(pclk), .SD(presetn), .Q(
        cpha_i), .QN(n878) );
  FD4 \SLAVE/ss_o_reg  ( .D(\SLAVE/N37 ), .CP(pclk), .SD(presetn), .Q(ss_o), 
        .QN(n849) );
  FD4 \SHIFT_REG/count3_reg[0]  ( .D(n378), .CP(pclk), .SD(presetn), .Q(
        \SHIFT_REG/count3 [0]) );
  FD4 \SHIFT_REG/count3_reg[1]  ( .D(n377), .CP(pclk), .SD(presetn), .Q(
        \SHIFT_REG/count3 [1]), .QN(n879) );
  FD4 \SHIFT_REG/count3_reg[2]  ( .D(n376), .CP(pclk), .SD(presetn), .Q(
        \SHIFT_REG/count3 [2]), .QN(n872) );
  FD4 \SHIFT_REG/count1_reg[0]  ( .D(n375), .CP(pclk), .SD(presetn), .Q(
        \SHIFT_REG/count1 [0]), .QN(n867) );
  FD4 \SHIFT_REG/count1_reg[1]  ( .D(n374), .CP(pclk), .SD(presetn), .Q(
        \SHIFT_REG/count1 [1]), .QN(n874) );
  FD4 \SHIFT_REG/count1_reg[2]  ( .D(n379), .CP(pclk), .SD(presetn), .Q(
        \SHIFT_REG/count1 [2]), .QN(n855) );
  FD4 \SLAVE/count_reg[0]  ( .D(\SLAVE/N76 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [0]) );
  FD4 \SLAVE/count_reg[1]  ( .D(\SLAVE/N77 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [1]) );
  FD4 \SLAVE/count_reg[2]  ( .D(\SLAVE/N78 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [2]) );
  FD4 \SLAVE/count_reg[3]  ( .D(\SLAVE/N79 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [3]) );
  FD4 \SLAVE/count_reg[4]  ( .D(\SLAVE/N80 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [4]) );
  FD4 \SLAVE/count_reg[5]  ( .D(\SLAVE/N81 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [5]) );
  FD4 \SLAVE/count_reg[6]  ( .D(\SLAVE/N82 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [6]) );
  FD4 \SLAVE/count_reg[7]  ( .D(\SLAVE/N83 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [7]) );
  FD4 \SLAVE/count_reg[8]  ( .D(\SLAVE/N84 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [8]) );
  FD4 \SLAVE/count_reg[9]  ( .D(\SLAVE/N85 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [9]) );
  FD4 \SLAVE/count_reg[10]  ( .D(\SLAVE/N86 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [10]), .QN(n850) );
  FD4 \SLAVE/count_reg[11]  ( .D(\SLAVE/N87 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [11]) );
  FD4 \SLAVE/count_reg[12]  ( .D(\SLAVE/N88 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [12]), .QN(n857) );
  FD4 \SLAVE/count_reg[13]  ( .D(\SLAVE/N89 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [13]) );
  FD4 \SLAVE/count_reg[14]  ( .D(\SLAVE/N90 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [14]) );
  FD4 \SLAVE/count_reg[15]  ( .D(\SLAVE/N91 ), .CP(pclk), .SD(presetn), .Q(
        \SLAVE/count [15]) );
  FD3 \SCG/sclk_o_reg  ( .D(\SCG/N26 ), .CP(pclk), .CD(n365), .SD(n366), .Q(
        sclk_o), .QN(n860) );
  NR2 U454 ( .A(\APB_INTERFACE/state [0]), .B(n869), .Z(pready_o) );
  NR2 U455 ( .A(n868), .B(n835), .Z(n403) );
  ND2 U456 ( .A(sppr_i[2]), .B(n403), .Z(n681) );
  AO7 U457 ( .A(sppr_i[2]), .B(n403), .C(n681), .Z(n495) );
  NR2 U458 ( .A(spr_i[0]), .B(spr_i[1]), .Z(n457) );
  ND2 U459 ( .A(n457), .B(n851), .Z(n407) );
  AO6 U460 ( .A(n868), .B(n835), .C(n403), .Z(n464) );
  IVP U461 ( .A(n464), .Z(n491) );
  AN3 U462 ( .A(n851), .B(n843), .C(spr_i[0]), .Z(n463) );
  IVP U463 ( .A(n463), .Z(n406) );
  AO4 U464 ( .A(n495), .B(n407), .C(n491), .D(n406), .Z(n405) );
  NR2 U465 ( .A(spr_i[0]), .B(n843), .Z(n467) );
  ND2 U466 ( .A(n467), .B(n851), .Z(n459) );
  NR2 U467 ( .A(sppr_i[0]), .B(n459), .Z(n404) );
  NR2 U468 ( .A(n405), .B(n404), .Z(n643) );
  NR2 U469 ( .A(sppr_i[0]), .B(n407), .Z(n584) );
  AO4 U470 ( .A(sppr_i[0]), .B(n406), .C(n407), .D(n491), .Z(n658) );
  NR2 U471 ( .A(n584), .B(n658), .Z(n414) );
  EO U472 ( .A(n643), .B(n414), .Z(n472) );
  NR2 U473 ( .A(n472), .B(\SLAVE/count [6]), .Z(n413) );
  IVP U474 ( .A(n459), .Z(n462) );
  NR2 U475 ( .A(n495), .B(n406), .Z(n409) );
  NR2 U476 ( .A(n875), .B(n843), .Z(n476) );
  ND2 U477 ( .A(n851), .B(n476), .Z(n456) );
  AO4 U478 ( .A(sppr_i[0]), .B(n456), .C(n407), .D(n681), .Z(n408) );
  AO1P U479 ( .A(n462), .B(n464), .C(n409), .D(n408), .Z(n645) );
  AN2P U480 ( .A(n643), .B(n414), .Z(n410) );
  ND2 U481 ( .A(n645), .B(n410), .Z(n587) );
  IVP U482 ( .A(n587), .Z(n411) );
  NR2 U483 ( .A(n645), .B(n410), .Z(n646) );
  NR2 U484 ( .A(n411), .B(n646), .Z(n486) );
  NR2 U485 ( .A(n486), .B(\SLAVE/count [7]), .Z(n412) );
  NR2 U486 ( .A(n413), .B(n412), .Z(n586) );
  AO6 U487 ( .A(n584), .B(n658), .C(n414), .Z(n581) );
  AO2 U488 ( .A(n581), .B(\SLAVE/count [5]), .C(n472), .D(\SLAVE/count [6]), 
        .Z(n416) );
  AO3 U489 ( .A(n581), .B(\SLAVE/count [5]), .C(n584), .D(\SLAVE/count [4]), 
        .Z(n415) );
  ND2 U490 ( .A(n416), .B(n415), .Z(n420) );
  NR2 U491 ( .A(\SLAVE/count [15]), .B(\SLAVE/count [13]), .Z(n578) );
  NR2 U492 ( .A(\SLAVE/count [11]), .B(\SLAVE/count [14]), .Z(n576) );
  NR4 U493 ( .A(\SLAVE/count [8]), .B(\SLAVE/count [9]), .C(\SLAVE/count [10]), 
        .D(\SLAVE/count [12]), .Z(n418) );
  ND2 U494 ( .A(n486), .B(\SLAVE/count [7]), .Z(n417) );
  ND4 U495 ( .A(n578), .B(n576), .C(n418), .D(n417), .Z(n419) );
  AO2 U496 ( .A(n586), .B(n420), .C(n587), .D(n419), .Z(n585) );
  AO7 U497 ( .A(send_data_i), .B(n585), .C(mstr_i), .Z(\SLAVE/N37 ) );
  IVDA U498 ( .A(presetn), .Y(n402), .Z(n832) );
  ND2 U499 ( .A(\SHIFT_REG/count2 [0]), .B(lsbfe_i), .Z(n722) );
  AO2 U500 ( .A(cpol_i), .B(cpha_i), .C(n878), .D(n840), .Z(n771) );
  IVP U501 ( .A(n771), .Z(n694) );
  NR2 U502 ( .A(ss_o), .B(n694), .Z(n704) );
  NR2 U503 ( .A(ss_o), .B(n771), .Z(n703) );
  AO2 U504 ( .A(n704), .B(miso_receive_sclk0_o), .C(n703), .D(
        miso_receive_sclk_o), .Z(n788) );
  NR2 U505 ( .A(n722), .B(n788), .Z(n786) );
  ND2 U506 ( .A(\SHIFT_REG/count2 [1]), .B(n786), .Z(n789) );
  AO7 U507 ( .A(\SHIFT_REG/count2 [1]), .B(n786), .C(n789), .Z(n421) );
  IVP U508 ( .A(n421), .Z(n371) );
  EO1 U509 ( .A(\APB_INTERFACE/spi_dr [2]), .B(pwdata_i[2]), .C(pwdata_i[2]), 
        .D(\APB_INTERFACE/spi_dr [2]), .Z(n444) );
  EO1 U510 ( .A(\APB_INTERFACE/spi_dr [0]), .B(pwdata_i[0]), .C(pwdata_i[0]), 
        .D(\APB_INTERFACE/spi_dr [0]), .Z(n443) );
  IVP U511 ( .A(pwdata_i[5]), .Z(n823) );
  AO2 U512 ( .A(\APB_INTERFACE/spi_dr [5]), .B(n823), .C(pwdata_i[5]), .D(n845), .Z(n425) );
  IVP U513 ( .A(pwdata_i[3]), .Z(n821) );
  AO2 U514 ( .A(\APB_INTERFACE/spi_dr [3]), .B(n821), .C(pwdata_i[3]), .D(n862), .Z(n424) );
  IVP U515 ( .A(pwdata_i[6]), .Z(n824) );
  AO2 U516 ( .A(\APB_INTERFACE/spi_dr [6]), .B(n824), .C(pwdata_i[6]), .D(n844), .Z(n423) );
  IVP U517 ( .A(pwdata_i[4]), .Z(n822) );
  AO2 U518 ( .A(\APB_INTERFACE/spi_dr [4]), .B(n822), .C(pwdata_i[4]), .D(n833), .Z(n422) );
  ND4 U519 ( .A(n425), .B(n424), .C(n423), .D(n422), .Z(n442) );
  AO4 U520 ( .A(\APB_INTERFACE/spi_dr [0]), .B(n841), .C(
        \APB_INTERFACE/spi_dr [1]), .D(n858), .Z(n429) );
  AO4 U521 ( .A(\APB_INTERFACE/spi_dr [2]), .B(n852), .C(
        \APB_INTERFACE/spi_dr [3]), .D(n837), .Z(n428) );
  AO4 U522 ( .A(\APB_INTERFACE/spi_dr [5]), .B(n839), .C(
        \APB_INTERFACE/spi_dr [6]), .D(n853), .Z(n427) );
  AO4 U523 ( .A(\APB_INTERFACE/spi_dr [7]), .B(n854), .C(
        \APB_INTERFACE/spi_dr [4]), .D(n838), .Z(n426) );
  NR4 U524 ( .A(n429), .B(n428), .C(n427), .D(n426), .Z(n432) );
  ND2 U525 ( .A(n862), .B(n845), .Z(n431) );
  ND4 U526 ( .A(n863), .B(n844), .C(n834), .D(n833), .Z(n430) );
  OR4P U527 ( .A(\APB_INTERFACE/spi_dr [0]), .B(\APB_INTERFACE/spi_dr [2]), 
        .C(n431), .D(n430), .Z(n612) );
  EO1 U528 ( .A(receive_data_i), .B(n432), .C(n612), .D(receive_data_i), .Z(
        n440) );
  AO2 U529 ( .A(\APB_INTERFACE/spi_dr [1]), .B(n858), .C(
        \APB_INTERFACE/spi_dr [3]), .D(n837), .Z(n436) );
  AO2 U530 ( .A(\APB_INTERFACE/spi_dr [0]), .B(n841), .C(
        \APB_INTERFACE/spi_dr [6]), .D(n853), .Z(n435) );
  AO2 U531 ( .A(\APB_INTERFACE/spi_dr [4]), .B(n838), .C(
        \APB_INTERFACE/spi_dr [7]), .D(n854), .Z(n434) );
  AO2 U532 ( .A(\APB_INTERFACE/spi_dr [2]), .B(n852), .C(
        \APB_INTERFACE/spi_dr [5]), .D(n839), .Z(n433) );
  ND4 U533 ( .A(n436), .B(n435), .C(n434), .D(n433), .Z(n439) );
  IVP U534 ( .A(pwdata_i[1]), .Z(n820) );
  AO2 U535 ( .A(\APB_INTERFACE/spi_dr [1]), .B(n820), .C(pwdata_i[1]), .D(n863), .Z(n438) );
  IVP U536 ( .A(pwdata_i[7]), .Z(n825) );
  AO2 U537 ( .A(\APB_INTERFACE/spi_dr [7]), .B(n825), .C(pwdata_i[7]), .D(n834), .Z(n437) );
  AO3 U538 ( .A(n440), .B(n439), .C(n438), .D(n437), .Z(n441) );
  NR4 U539 ( .A(n444), .B(n443), .C(n442), .D(n441), .Z(n698) );
  IVP U540 ( .A(n698), .Z(n625) );
  AO4 U541 ( .A(n625), .B(\APB_INTERFACE/spi_dr [2]), .C(data_mosi_i[2]), .D(
        n698), .Z(n445) );
  IVP U542 ( .A(n445), .Z(n391) );
  AO4 U543 ( .A(n625), .B(\APB_INTERFACE/spi_dr [0]), .C(data_mosi_i[0]), .D(
        n698), .Z(n446) );
  IVP U544 ( .A(n446), .Z(n389) );
  AO4 U545 ( .A(n836), .B(data_mosi_i[0]), .C(\SHIFT_REG/shift_register [0]), 
        .D(send_data_i), .Z(n447) );
  IVP U546 ( .A(n447), .Z(n340) );
  AO4 U547 ( .A(n836), .B(data_mosi_i[6]), .C(\SHIFT_REG/shift_register [6]), 
        .D(send_data_i), .Z(n448) );
  IVP U548 ( .A(n448), .Z(n346) );
  AO4 U549 ( .A(n836), .B(data_mosi_i[5]), .C(\SHIFT_REG/shift_register [5]), 
        .D(send_data_i), .Z(n449) );
  IVP U550 ( .A(n449), .Z(n345) );
  AO4 U551 ( .A(n836), .B(data_mosi_i[4]), .C(\SHIFT_REG/shift_register [4]), 
        .D(send_data_i), .Z(n450) );
  IVP U552 ( .A(n450), .Z(n344) );
  AO4 U553 ( .A(n836), .B(data_mosi_i[3]), .C(\SHIFT_REG/shift_register [3]), 
        .D(send_data_i), .Z(n451) );
  IVP U554 ( .A(n451), .Z(n343) );
  AO4 U555 ( .A(n836), .B(data_mosi_i[2]), .C(\SHIFT_REG/shift_register [2]), 
        .D(send_data_i), .Z(n452) );
  IVP U556 ( .A(n452), .Z(n342) );
  AO4 U557 ( .A(n836), .B(data_mosi_i[1]), .C(\SHIFT_REG/shift_register [1]), 
        .D(send_data_i), .Z(n453) );
  IVP U558 ( .A(n453), .Z(n341) );
  AO4 U559 ( .A(n836), .B(data_mosi_i[7]), .C(\SHIFT_REG/shift_register [7]), 
        .D(send_data_i), .Z(n454) );
  IVP U560 ( .A(n454), .Z(n339) );
  NR4 U561 ( .A(n846), .B(n876), .C(ss_o), .D(\APB_INTERFACE/spi_cr1_1 ), .Z(
        n604) );
  NR2 U562 ( .A(n612), .B(n604), .Z(n455) );
  AO4 U563 ( .A(n612), .B(n848), .C(n877), .D(n455), .Z(
        spi_interrupt_request_o) );
  AN4P U564 ( .A(\APB_INTERFACE/state [0]), .B(penable_i), .C(psel_i), .D(n869), .Z(\APB_INTERFACE/ns1[1] ) );
  IVP U565 ( .A(n456), .Z(n470) );
  IVP U566 ( .A(n495), .Z(n480) );
  ND2 U567 ( .A(spr_i[2]), .B(n457), .Z(n477) );
  NR2 U568 ( .A(n491), .B(n477), .Z(n461) );
  NR2 U569 ( .A(spr_i[1]), .B(n851), .Z(n458) );
  ND2 U570 ( .A(spr_i[0]), .B(n458), .Z(n475) );
  AO4 U571 ( .A(sppr_i[0]), .B(n475), .C(n459), .D(n681), .Z(n460) );
  AO1P U572 ( .A(n470), .B(n480), .C(n461), .D(n460), .Z(n665) );
  IVP U573 ( .A(n681), .Z(n494) );
  AO2 U574 ( .A(n494), .B(n463), .C(n480), .D(n462), .Z(n466) );
  ND2 U575 ( .A(n464), .B(n470), .Z(n465) );
  AO3 U576 ( .A(sppr_i[0]), .B(n477), .C(n466), .D(n465), .Z(n654) );
  NR2 U577 ( .A(n654), .B(n587), .Z(n481) );
  ND2 U578 ( .A(n665), .B(n481), .Z(n510) );
  NR2 U579 ( .A(n475), .B(n491), .Z(n469) );
  ND2 U580 ( .A(spr_i[2]), .B(n467), .Z(n680) );
  AO4 U581 ( .A(sppr_i[0]), .B(n680), .C(n495), .D(n477), .Z(n468) );
  AO1P U582 ( .A(n494), .B(n470), .C(n469), .D(n468), .Z(n669) );
  EN U583 ( .A(n669), .B(\SCG/count [6]), .Z(n509) );
  EO1 U584 ( .A(n584), .B(\SCG/count [0]), .C(\SCG/count [0]), .D(n584), .Z(
        n657) );
  ND2 U585 ( .A(\SCG/count [2]), .B(n472), .Z(n471) );
  AO3 U586 ( .A(\SCG/count [2]), .B(n472), .C(n657), .D(n471), .Z(n506) );
  NR2 U587 ( .A(\SCG/count [11]), .B(\SCG/count [10]), .Z(n655) );
  ND2 U588 ( .A(\SCG/count [1]), .B(n581), .Z(n473) );
  AO3 U589 ( .A(\SCG/count [1]), .B(n581), .C(n655), .D(n473), .Z(n505) );
  IVP U590 ( .A(n510), .Z(n474) );
  ND2 U591 ( .A(n669), .B(n474), .Z(n490) );
  IVP U592 ( .A(n475), .Z(n493) );
  NR2 U593 ( .A(n680), .B(n491), .Z(n479) );
  ND2 U594 ( .A(spr_i[2]), .B(n476), .Z(n678) );
  AO4 U595 ( .A(sppr_i[0]), .B(n678), .C(n477), .D(n681), .Z(n478) );
  AO1P U596 ( .A(n493), .B(n480), .C(n479), .D(n478), .Z(n489) );
  EN U597 ( .A(n489), .B(\SCG/count [7]), .Z(n672) );
  EO U598 ( .A(\SCG/count [4]), .B(n654), .Z(n649) );
  EN U599 ( .A(n665), .B(\SCG/count [5]), .Z(n661) );
  EN U600 ( .A(n481), .B(n661), .Z(n483) );
  ND2 U601 ( .A(n587), .B(n649), .Z(n482) );
  AO3 U602 ( .A(n587), .B(n649), .C(n483), .D(n482), .Z(n485) );
  NR2 U603 ( .A(\SCG/count [3]), .B(n486), .Z(n484) );
  AO1P U604 ( .A(\SCG/count [3]), .B(n486), .C(n485), .D(n484), .Z(n488) );
  ND2 U605 ( .A(n490), .B(n672), .Z(n487) );
  AO3 U606 ( .A(n490), .B(n672), .C(n488), .D(n487), .Z(n504) );
  IVP U607 ( .A(n489), .Z(n676) );
  NR2 U608 ( .A(n676), .B(n490), .Z(n498) );
  AO4 U609 ( .A(n680), .B(n495), .C(n678), .D(n491), .Z(n492) );
  AO6 U610 ( .A(n494), .B(n493), .C(n492), .Z(n677) );
  NR2 U611 ( .A(n677), .B(n498), .Z(n497) );
  AO6 U612 ( .A(n498), .B(n677), .C(n497), .Z(n502) );
  AO4 U613 ( .A(n680), .B(n681), .C(n678), .D(n495), .Z(n496) );
  EO U614 ( .A(\SCG/count [9]), .B(n496), .Z(n688) );
  NR2 U615 ( .A(n497), .B(n688), .Z(n500) );
  ND2 U616 ( .A(n677), .B(n498), .Z(n499) );
  AO2 U617 ( .A(\SCG/count [8]), .B(n500), .C(n688), .D(n499), .Z(n501) );
  AO7 U618 ( .A(\SCG/count [8]), .B(n502), .C(n501), .Z(n503) );
  NR4 U619 ( .A(n506), .B(n505), .C(n504), .D(n503), .Z(n508) );
  ND2 U620 ( .A(n510), .B(n509), .Z(n507) );
  AO3 U621 ( .A(n510), .B(n509), .C(n508), .D(n507), .Z(n695) );
  IVP U622 ( .A(n695), .Z(n511) );
  NR3 U623 ( .A(ss_o), .B(\SCG/count [0]), .C(n511), .Z(\SCG/N66 ) );
  AN2P U624 ( .A(\SCG/count [0]), .B(\SCG/count [1]), .Z(n513) );
  AO3 U625 ( .A(\SCG/count [0]), .B(\SCG/count [1]), .C(n849), .D(n695), .Z(
        n512) );
  NR2 U626 ( .A(n513), .B(n512), .Z(\SCG/N67 ) );
  AN2P U627 ( .A(\SCG/count [2]), .B(n513), .Z(n515) );
  AO3 U628 ( .A(\SCG/count [2]), .B(n513), .C(n849), .D(n695), .Z(n514) );
  NR2 U629 ( .A(n515), .B(n514), .Z(\SCG/N68 ) );
  AN2P U630 ( .A(\SCG/count [3]), .B(n515), .Z(n517) );
  AO3 U631 ( .A(\SCG/count [3]), .B(n515), .C(n849), .D(n695), .Z(n516) );
  NR2 U632 ( .A(n517), .B(n516), .Z(\SCG/N69 ) );
  AN2P U633 ( .A(\SCG/count [4]), .B(n517), .Z(n519) );
  AO3 U634 ( .A(\SCG/count [4]), .B(n517), .C(n849), .D(n695), .Z(n518) );
  NR2 U635 ( .A(n519), .B(n518), .Z(\SCG/N70 ) );
  AN2P U636 ( .A(\SCG/count [5]), .B(n519), .Z(n521) );
  AO3 U637 ( .A(\SCG/count [5]), .B(n519), .C(n849), .D(n695), .Z(n520) );
  NR2 U638 ( .A(n521), .B(n520), .Z(\SCG/N71 ) );
  AN2P U639 ( .A(\SCG/count [6]), .B(n521), .Z(n523) );
  AO3 U640 ( .A(\SCG/count [6]), .B(n521), .C(n849), .D(n695), .Z(n522) );
  NR2 U641 ( .A(n523), .B(n522), .Z(\SCG/N72 ) );
  ND2 U642 ( .A(\SCG/count [7]), .B(n523), .Z(n525) );
  IVP U643 ( .A(n525), .Z(n526) );
  AO3 U644 ( .A(\SCG/count [7]), .B(n523), .C(n849), .D(n695), .Z(n524) );
  NR2 U645 ( .A(n526), .B(n524), .Z(\SCG/N73 ) );
  NR2 U646 ( .A(n861), .B(n525), .Z(n528) );
  AO3 U647 ( .A(\SCG/count [8]), .B(n526), .C(n849), .D(n695), .Z(n527) );
  NR2 U648 ( .A(n528), .B(n527), .Z(\SCG/N74 ) );
  AN2P U649 ( .A(\SCG/count [9]), .B(n528), .Z(n530) );
  AO3 U650 ( .A(\SCG/count [9]), .B(n528), .C(n849), .D(n695), .Z(n529) );
  NR2 U651 ( .A(n530), .B(n529), .Z(\SCG/N75 ) );
  AN2P U652 ( .A(\SCG/count [10]), .B(n530), .Z(n534) );
  AO3 U653 ( .A(\SCG/count [10]), .B(n530), .C(n849), .D(n695), .Z(n531) );
  NR2 U654 ( .A(n534), .B(n531), .Z(\SCG/N76 ) );
  AO3 U656 ( .A(n534), .B(\SCG/count [11]), .C(1'b1), .D(n849), .Z(n533) );
  AO6 U657 ( .A(n534), .B(\SCG/count [11]), .C(n533), .Z(\SCG/N77 ) );
  MUX31L U658 ( .D0(sclk_o), .D1(n860), .D2(n840), .A(n695), .B(ss_o), .Z(
        \SCG/N26 ) );
  IVP U659 ( .A(\SLAVE/N37 ), .Z(n574) );
  AO7 U660 ( .A(send_data_i), .B(\SLAVE/count [0]), .C(n574), .Z(\SLAVE/N76 )
         );
  ND2 U661 ( .A(\SLAVE/count [0]), .B(\SLAVE/count [1]), .Z(n536) );
  AO3 U662 ( .A(\SLAVE/count [0]), .B(\SLAVE/count [1]), .C(n836), .D(n536), 
        .Z(n535) );
  ND2 U663 ( .A(n574), .B(n535), .Z(\SLAVE/N77 ) );
  IVP U664 ( .A(n536), .Z(n537) );
  ND2 U665 ( .A(n537), .B(\SLAVE/count [2]), .Z(n539) );
  AO3 U666 ( .A(n537), .B(\SLAVE/count [2]), .C(n836), .D(n539), .Z(n538) );
  ND2 U667 ( .A(n574), .B(n538), .Z(\SLAVE/N78 ) );
  IVP U668 ( .A(n539), .Z(n540) );
  ND2 U669 ( .A(n540), .B(\SLAVE/count [3]), .Z(n591) );
  AO3 U670 ( .A(n540), .B(\SLAVE/count [3]), .C(n836), .D(n591), .Z(n541) );
  ND2 U671 ( .A(n574), .B(n541), .Z(\SLAVE/N79 ) );
  IVP U672 ( .A(n591), .Z(n542) );
  ND2 U673 ( .A(\SLAVE/count [4]), .B(n542), .Z(n544) );
  AO3 U674 ( .A(\SLAVE/count [4]), .B(n542), .C(n836), .D(n544), .Z(n543) );
  ND2 U675 ( .A(n574), .B(n543), .Z(\SLAVE/N80 ) );
  IVP U676 ( .A(n544), .Z(n545) );
  ND2 U677 ( .A(\SLAVE/count [5]), .B(n545), .Z(n547) );
  AO3 U678 ( .A(\SLAVE/count [5]), .B(n545), .C(n836), .D(n547), .Z(n546) );
  ND2 U679 ( .A(n574), .B(n546), .Z(\SLAVE/N81 ) );
  IVP U680 ( .A(n547), .Z(n548) );
  ND2 U681 ( .A(\SLAVE/count [6]), .B(n548), .Z(n550) );
  AO3 U682 ( .A(\SLAVE/count [6]), .B(n548), .C(n836), .D(n550), .Z(n549) );
  ND2 U683 ( .A(n574), .B(n549), .Z(\SLAVE/N82 ) );
  IVP U684 ( .A(n550), .Z(n551) );
  ND2 U685 ( .A(\SLAVE/count [7]), .B(n551), .Z(n553) );
  AO3 U686 ( .A(\SLAVE/count [7]), .B(n551), .C(n836), .D(n553), .Z(n552) );
  ND2 U687 ( .A(n574), .B(n552), .Z(\SLAVE/N83 ) );
  IVP U688 ( .A(n553), .Z(n554) );
  ND2 U689 ( .A(\SLAVE/count [8]), .B(n554), .Z(n556) );
  AO3 U690 ( .A(\SLAVE/count [8]), .B(n554), .C(n836), .D(n556), .Z(n555) );
  ND2 U691 ( .A(n574), .B(n555), .Z(\SLAVE/N84 ) );
  IVP U692 ( .A(n556), .Z(n557) );
  ND2 U693 ( .A(\SLAVE/count [9]), .B(n557), .Z(n559) );
  AO3 U694 ( .A(\SLAVE/count [9]), .B(n557), .C(n836), .D(n559), .Z(n558) );
  ND2 U695 ( .A(n574), .B(n558), .Z(\SLAVE/N85 ) );
  NR2 U696 ( .A(n850), .B(n559), .Z(n561) );
  AO1P U697 ( .A(n850), .B(n559), .C(send_data_i), .D(n561), .Z(n560) );
  OR2P U698 ( .A(\SLAVE/N37 ), .B(n560), .Z(\SLAVE/N86 ) );
  ND2 U699 ( .A(\SLAVE/count [11]), .B(n561), .Z(n563) );
  AO3 U700 ( .A(\SLAVE/count [11]), .B(n561), .C(n836), .D(n563), .Z(n562) );
  ND2 U701 ( .A(n574), .B(n562), .Z(\SLAVE/N87 ) );
  NR2 U702 ( .A(n857), .B(n563), .Z(n565) );
  AO1P U703 ( .A(n857), .B(n563), .C(send_data_i), .D(n565), .Z(n564) );
  OR2P U704 ( .A(\SLAVE/N37 ), .B(n564), .Z(\SLAVE/N88 ) );
  ND2 U705 ( .A(\SLAVE/count [13]), .B(n565), .Z(n567) );
  AO3 U706 ( .A(\SLAVE/count [13]), .B(n565), .C(n836), .D(n567), .Z(n566) );
  ND2 U707 ( .A(n574), .B(n566), .Z(\SLAVE/N89 ) );
  IVP U708 ( .A(n567), .Z(n568) );
  ND2 U709 ( .A(\SLAVE/count [14]), .B(n568), .Z(n570) );
  AO3 U710 ( .A(\SLAVE/count [14]), .B(n568), .C(n836), .D(n570), .Z(n569) );
  ND2 U711 ( .A(n574), .B(n569), .Z(\SLAVE/N90 ) );
  IVP U712 ( .A(n570), .Z(n572) );
  ND2 U713 ( .A(\SLAVE/count [15]), .B(n572), .Z(n571) );
  AO3 U714 ( .A(\SLAVE/count [15]), .B(n572), .C(n836), .D(n571), .Z(n573) );
  ND2 U715 ( .A(n574), .B(n573), .Z(\SLAVE/N91 ) );
  AN2P U716 ( .A(\SLAVE/count [8]), .B(\SLAVE/count [15]), .Z(n577) );
  AN2P U717 ( .A(\SLAVE/count [12]), .B(\SLAVE/count [11]), .Z(n575) );
  AO4 U718 ( .A(n578), .B(n577), .C(n576), .D(n575), .Z(n590) );
  AO3 U719 ( .A(\SLAVE/count [13]), .B(n857), .C(mstr_i), .D(n836), .Z(n580)
         );
  NR2 U720 ( .A(\SLAVE/count [9]), .B(n850), .Z(n579) );
  AO1P U721 ( .A(n850), .B(\SLAVE/count [8]), .C(n580), .D(n579), .Z(n583) );
  OR2P U722 ( .A(n581), .B(\SLAVE/count [5]), .Z(n582) );
  AO3 U723 ( .A(n584), .B(\SLAVE/count [4]), .C(n583), .D(n582), .Z(n589) );
  AO3 U724 ( .A(\SLAVE/count [14]), .B(n587), .C(n586), .D(n585), .Z(n588) );
  NR4 U725 ( .A(n591), .B(n590), .C(n589), .D(n588), .Z(\SLAVE/N18 ) );
  NR2 U726 ( .A(paddr_i[2]), .B(paddr_i[0]), .Z(n592) );
  ND2 U727 ( .A(paddr_i[1]), .B(n592), .Z(n812) );
  IVP U728 ( .A(n812), .Z(n616) );
  IVP U729 ( .A(paddr_i[1]), .Z(n605) );
  ND2 U730 ( .A(n592), .B(n605), .Z(n818) );
  IVP U731 ( .A(n818), .Z(n622) );
  AO2 U732 ( .A(spr_i[0]), .B(n616), .C(lsbfe_i), .D(n622), .Z(n597) );
  IVP U733 ( .A(paddr_i[2]), .Z(n593) );
  ND2 U734 ( .A(paddr_i[0]), .B(n605), .Z(n594) );
  NR2 U735 ( .A(n593), .B(n594), .Z(n626) );
  NR2 U736 ( .A(paddr_i[2]), .B(n594), .Z(n815) );
  AO2 U737 ( .A(\APB_INTERFACE/spi_dr [0]), .B(n626), .C(n815), .D(
        \APB_INTERFACE/spi_cr2_0 ), .Z(n596) );
  IVP U738 ( .A(pwrite_i), .Z(n595) );
  ND2 U739 ( .A(pready_o), .B(n595), .Z(n624) );
  AO6 U740 ( .A(n597), .B(n596), .C(n624), .Z(prdata_o[0]) );
  AO2 U741 ( .A(\APB_INTERFACE/spi_dr [1]), .B(n626), .C(
        \APB_INTERFACE/spi_cr1_1 ), .D(n622), .Z(n599) );
  ND2 U742 ( .A(n616), .B(spr_i[1]), .Z(n598) );
  AO6 U743 ( .A(n599), .B(n598), .C(n624), .Z(prdata_o[1]) );
  AO2 U744 ( .A(spr_i[2]), .B(n616), .C(cpha_i), .D(n622), .Z(n601) );
  AO2 U745 ( .A(\APB_INTERFACE/spi_dr [2]), .B(n626), .C(n815), .D(
        \APB_INTERFACE/spi_cr2 [2]), .Z(n600) );
  AO6 U746 ( .A(n601), .B(n600), .C(n624), .Z(prdata_o[2]) );
  AO2 U747 ( .A(\APB_INTERFACE/spi_dr [3]), .B(n626), .C(n815), .D(
        \APB_INTERFACE/spi_cr2 [3]), .Z(n603) );
  ND2 U748 ( .A(n622), .B(cpol_i), .Z(n602) );
  AO6 U749 ( .A(n603), .B(n602), .C(n624), .Z(prdata_o[3]) );
  AO4 U750 ( .A(n835), .B(n812), .C(n846), .D(n818), .Z(n610) );
  IVP U751 ( .A(n626), .Z(n628) );
  IVP U752 ( .A(n604), .Z(n608) );
  NR2 U753 ( .A(n605), .B(paddr_i[2]), .Z(n606) );
  ND2 U754 ( .A(paddr_i[0]), .B(n606), .Z(n620) );
  IVP U755 ( .A(n620), .Z(n613) );
  ND2 U756 ( .A(presetn), .B(n613), .Z(n607) );
  AO4 U757 ( .A(n833), .B(n628), .C(n608), .D(n607), .Z(n609) );
  AO1P U758 ( .A(\APB_INTERFACE/spi_cr2 [4]), .B(n815), .C(n610), .D(n609), 
        .Z(n611) );
  NR2 U759 ( .A(n611), .B(n624), .Z(prdata_o[4]) );
  ND2 U760 ( .A(presetn), .B(n612), .Z(n619) );
  AO2 U761 ( .A(\APB_INTERFACE/spi_dr [5]), .B(n626), .C(n613), .D(n619), .Z(
        n615) );
  AO2 U762 ( .A(sppr_i[1]), .B(n616), .C(n622), .D(\APB_INTERFACE/spi_cr1 [5]), 
        .Z(n614) );
  AO6 U763 ( .A(n615), .B(n614), .C(n624), .Z(prdata_o[5]) );
  AO2 U764 ( .A(\APB_INTERFACE/spi_dr [6]), .B(n626), .C(n622), .D(
        \APB_INTERFACE/spi_cr1 [6]), .Z(n618) );
  ND2 U765 ( .A(n616), .B(sppr_i[2]), .Z(n617) );
  AO6 U766 ( .A(n618), .B(n617), .C(n624), .Z(prdata_o[6]) );
  AO4 U767 ( .A(n834), .B(n628), .C(n620), .D(n619), .Z(n621) );
  AO6 U768 ( .A(\APB_INTERFACE/spi_cr1 [7]), .B(n622), .C(n621), .Z(n623) );
  NR2 U769 ( .A(n624), .B(n623), .Z(prdata_o[7]) );
  ND2 U770 ( .A(pready_o), .B(pwrite_i), .Z(n819) );
  ND2 U771 ( .A(n819), .B(n625), .Z(n627) );
  IVP U772 ( .A(n627), .Z(n827) );
  ND2 U773 ( .A(receive_data_i), .B(n827), .Z(n639) );
  AO4 U774 ( .A(receive_data_i), .B(n627), .C(n626), .D(n819), .Z(n637) );
  NR2 U775 ( .A(n819), .B(n628), .Z(n636) );
  AO2 U776 ( .A(\APB_INTERFACE/spi_dr [0]), .B(n637), .C(pwdata_i[0]), .D(n636), .Z(n629) );
  AO7 U777 ( .A(n841), .B(n639), .C(n629), .Z(\APB_INTERFACE/N96 ) );
  AO2 U778 ( .A(\APB_INTERFACE/spi_dr [1]), .B(n637), .C(pwdata_i[1]), .D(n636), .Z(n630) );
  AO7 U779 ( .A(n858), .B(n639), .C(n630), .Z(\APB_INTERFACE/N97 ) );
  AO2 U780 ( .A(\APB_INTERFACE/spi_dr [2]), .B(n637), .C(pwdata_i[2]), .D(n636), .Z(n631) );
  AO7 U781 ( .A(n852), .B(n639), .C(n631), .Z(\APB_INTERFACE/N98 ) );
  AO2 U782 ( .A(\APB_INTERFACE/spi_dr [3]), .B(n637), .C(pwdata_i[3]), .D(n636), .Z(n632) );
  AO7 U783 ( .A(n837), .B(n639), .C(n632), .Z(\APB_INTERFACE/N99 ) );
  AO2 U784 ( .A(\APB_INTERFACE/spi_dr [4]), .B(n637), .C(pwdata_i[4]), .D(n636), .Z(n633) );
  AO7 U785 ( .A(n838), .B(n639), .C(n633), .Z(\APB_INTERFACE/N100 ) );
  AO2 U786 ( .A(\APB_INTERFACE/spi_dr [5]), .B(n637), .C(pwdata_i[5]), .D(n636), .Z(n634) );
  AO7 U787 ( .A(n839), .B(n639), .C(n634), .Z(\APB_INTERFACE/N101 ) );
  AO2 U788 ( .A(\APB_INTERFACE/spi_dr [6]), .B(n637), .C(pwdata_i[6]), .D(n636), .Z(n635) );
  AO7 U789 ( .A(n853), .B(n639), .C(n635), .Z(\APB_INTERFACE/N102 ) );
  AO2 U790 ( .A(\APB_INTERFACE/spi_dr [7]), .B(n637), .C(pwdata_i[7]), .D(n636), .Z(n638) );
  AO7 U791 ( .A(n854), .B(n639), .C(n638), .Z(\APB_INTERFACE/N103 ) );
  AN2P U792 ( .A(n849), .B(pready_o), .Z(pslverr_o) );
  ND2 U793 ( .A(cpol_i), .B(n402), .Z(n366) );
  ND2 U794 ( .A(n840), .B(n402), .Z(n365) );
  IVP U795 ( .A(psel_i), .Z(n642) );
  NR2 U796 ( .A(penable_i), .B(\APB_INTERFACE/state [1]), .Z(n640) );
  NR2 U797 ( .A(pready_o), .B(n640), .Z(n641) );
  NR2 U798 ( .A(n642), .B(n641), .Z(n400) );
  IVP U799 ( .A(n643), .Z(n652) );
  NR2 U800 ( .A(n652), .B(n658), .Z(n644) );
  ND2 U801 ( .A(n645), .B(n644), .Z(n653) );
  ND2 U802 ( .A(\SCG/count [3]), .B(n649), .Z(n651) );
  IVP U803 ( .A(n646), .Z(n648) );
  ND2 U804 ( .A(\SCG/count [3]), .B(n648), .Z(n647) );
  AO3 U805 ( .A(\SCG/count [3]), .B(n648), .C(n653), .D(n647), .Z(n650) );
  AO4 U806 ( .A(n653), .B(n651), .C(n650), .D(n649), .Z(n692) );
  EO1 U807 ( .A(n658), .B(n652), .C(n652), .D(n658), .Z(n664) );
  OR2P U808 ( .A(n654), .B(n653), .Z(n666) );
  AO7 U809 ( .A(n658), .B(\SCG/count [1]), .C(n655), .Z(n656) );
  AO1P U810 ( .A(n658), .B(\SCG/count [1]), .C(n657), .D(n656), .Z(n660) );
  ND2 U811 ( .A(n661), .B(n666), .Z(n659) );
  AO3 U812 ( .A(n661), .B(n666), .C(n660), .D(n659), .Z(n663) );
  NR2 U813 ( .A(\SCG/count [2]), .B(n664), .Z(n662) );
  AO1P U814 ( .A(\SCG/count [2]), .B(n664), .C(n663), .D(n662), .Z(n691) );
  IVP U815 ( .A(n665), .Z(n667) );
  NR2 U816 ( .A(n667), .B(n666), .Z(n668) );
  ND2 U817 ( .A(n669), .B(n668), .Z(n675) );
  ND2 U818 ( .A(\SCG/count [6]), .B(n672), .Z(n674) );
  OR2P U819 ( .A(n669), .B(n668), .Z(n671) );
  ND2 U820 ( .A(\SCG/count [6]), .B(n671), .Z(n670) );
  AO3 U821 ( .A(\SCG/count [6]), .B(n671), .C(n675), .D(n670), .Z(n673) );
  AO4 U822 ( .A(n675), .B(n674), .C(n673), .D(n672), .Z(n690) );
  NR2 U823 ( .A(n676), .B(n675), .Z(n679) );
  ND2 U824 ( .A(n677), .B(n679), .Z(n687) );
  EO1 U825 ( .A(n677), .B(n679), .C(n679), .D(n677), .Z(n684) );
  AO3 U826 ( .A(n681), .B(n680), .C(n679), .D(n678), .Z(n683) );
  NR2 U827 ( .A(n861), .B(n684), .Z(n682) );
  AO2 U828 ( .A(n861), .B(n684), .C(n683), .D(n682), .Z(n686) );
  NR2 U829 ( .A(n688), .B(n687), .Z(n685) );
  AO1P U830 ( .A(n688), .B(n687), .C(n686), .D(n685), .Z(n689) );
  ND4 U831 ( .A(n692), .B(n691), .C(n690), .D(n689), .Z(n697) );
  ND2 U832 ( .A(sclk_o), .B(n704), .Z(n693) );
  AO4 U833 ( .A(n771), .B(n865), .C(n697), .D(n693), .Z(n399) );
  AO4 U834 ( .A(n771), .B(n870), .C(n695), .D(n693), .Z(n398) );
  ND2 U835 ( .A(n703), .B(n860), .Z(n696) );
  AO4 U836 ( .A(n695), .B(n696), .C(n694), .D(n847), .Z(n397) );
  EON1 U837 ( .A(n697), .B(n696), .C(n771), .D(mosi_send_sclk_o), .Z(n396) );
  EO1 U838 ( .A(n698), .B(n844), .C(data_mosi_i[6]), .D(n698), .Z(n395) );
  EO1 U839 ( .A(n698), .B(n845), .C(data_mosi_i[5]), .D(n698), .Z(n394) );
  EO1 U840 ( .A(n698), .B(n833), .C(data_mosi_i[4]), .D(n698), .Z(n393) );
  EO1 U841 ( .A(n698), .B(n862), .C(data_mosi_i[3]), .D(n698), .Z(n392) );
  EO1 U842 ( .A(n698), .B(n863), .C(data_mosi_i[1]), .D(n698), .Z(n390) );
  EO1 U843 ( .A(n698), .B(n834), .C(data_mosi_i[7]), .D(n698), .Z(n388) );
  NR2 U844 ( .A(\SHIFT_REG/count2 [2]), .B(\SHIFT_REG/count2 [1]), .Z(n723) );
  ND2 U845 ( .A(lsbfe_i), .B(n864), .Z(n787) );
  IVP U846 ( .A(n787), .Z(n752) );
  NR2 U847 ( .A(lsbfe_i), .B(\SHIFT_REG/count3 [0]), .Z(n773) );
  NR2 U848 ( .A(\SHIFT_REG/count3 [2]), .B(\SHIFT_REG/count3 [1]), .Z(n725) );
  AO2 U849 ( .A(n723), .B(n752), .C(n773), .D(n725), .Z(n721) );
  ND2 U850 ( .A(\SHIFT_REG/count3 [2]), .B(\SHIFT_REG/count3 [1]), .Z(n754) );
  NR2 U851 ( .A(n853), .B(n754), .Z(n700) );
  ND2 U852 ( .A(\SHIFT_REG/count3 [1]), .B(n872), .Z(n730) );
  ND2 U853 ( .A(\SHIFT_REG/count3 [2]), .B(n879), .Z(n741) );
  AO4 U854 ( .A(n852), .B(n730), .C(n838), .D(n741), .Z(n699) );
  AO1P U855 ( .A(\SHIFT_REG/temp_reg [0]), .B(n725), .C(n700), .D(n699), .Z(
        n711) );
  NR2 U856 ( .A(n711), .B(n849), .Z(n753) );
  ND2 U857 ( .A(n725), .B(n753), .Z(n720) );
  IVP U858 ( .A(n788), .Z(n774) );
  AN2P U859 ( .A(n856), .B(\SHIFT_REG/count3 [0]), .Z(n761) );
  NR2 U860 ( .A(n839), .B(n741), .Z(n702) );
  AO4 U861 ( .A(n854), .B(n754), .C(n837), .D(n730), .Z(n701) );
  AO1P U862 ( .A(n725), .B(\SHIFT_REG/temp_reg [1]), .C(n702), .D(n701), .Z(
        n724) );
  AO2 U863 ( .A(n704), .B(n870), .C(n703), .D(n847), .Z(n710) );
  NR2 U864 ( .A(\SHIFT_REG/count2 [1]), .B(n842), .Z(n746) );
  AO2 U865 ( .A(\SHIFT_REG/temp_reg [5]), .B(n746), .C(\SHIFT_REG/temp_reg [1]), .D(n723), .Z(n706) );
  NR2 U866 ( .A(n842), .B(n871), .Z(n763) );
  NR2 U867 ( .A(\SHIFT_REG/count2 [2]), .B(n871), .Z(n735) );
  AO2 U868 ( .A(\SHIFT_REG/temp_reg [7]), .B(n763), .C(\SHIFT_REG/temp_reg [3]), .D(n735), .Z(n705) );
  ND2 U869 ( .A(n706), .B(n705), .Z(n715) );
  AO2 U870 ( .A(n746), .B(\SHIFT_REG/temp_reg [4]), .C(n723), .D(
        \SHIFT_REG/temp_reg [0]), .Z(n708) );
  AO2 U871 ( .A(n763), .B(\SHIFT_REG/temp_reg [6]), .C(n735), .D(
        \SHIFT_REG/temp_reg [2]), .Z(n707) );
  ND2 U872 ( .A(n708), .B(n707), .Z(n714) );
  AO4 U873 ( .A(n715), .B(n722), .C(n714), .D(n787), .Z(n709) );
  AO1P U874 ( .A(n761), .B(n724), .C(n710), .D(n709), .Z(n713) );
  ND2 U875 ( .A(n773), .B(n711), .Z(n712) );
  AO2 U876 ( .A(miso_i), .B(n774), .C(n713), .D(n712), .Z(n718) );
  IVP U877 ( .A(n718), .Z(n755) );
  AO2 U878 ( .A(\SHIFT_REG/count2 [0]), .B(n715), .C(n714), .D(n864), .Z(n716)
         );
  NR2 U879 ( .A(n849), .B(n716), .Z(n717) );
  NR2 U880 ( .A(n755), .B(n717), .Z(n757) );
  AO6 U881 ( .A(n718), .B(n725), .C(n757), .Z(n726) );
  NR2 U882 ( .A(n721), .B(n726), .Z(n719) );
  AO2 U883 ( .A(n841), .B(n721), .C(n720), .D(n719), .Z(n387) );
  IVP U884 ( .A(n722), .Z(n762) );
  AO2 U885 ( .A(n723), .B(n762), .C(n725), .D(n761), .Z(n729) );
  NR2 U886 ( .A(n724), .B(n849), .Z(n764) );
  ND2 U887 ( .A(n725), .B(n764), .Z(n728) );
  NR2 U888 ( .A(n729), .B(n726), .Z(n727) );
  AO2 U889 ( .A(n858), .B(n729), .C(n728), .D(n727), .Z(n386) );
  IVP U890 ( .A(n730), .Z(n736) );
  AO2 U891 ( .A(n735), .B(n752), .C(n773), .D(n736), .Z(n734) );
  ND2 U892 ( .A(n736), .B(n753), .Z(n733) );
  NR2 U893 ( .A(n755), .B(n730), .Z(n731) );
  NR2 U894 ( .A(n757), .B(n731), .Z(n737) );
  NR2 U895 ( .A(n734), .B(n737), .Z(n732) );
  AO2 U896 ( .A(n852), .B(n734), .C(n733), .D(n732), .Z(n385) );
  AO2 U897 ( .A(n735), .B(n762), .C(n736), .D(n761), .Z(n740) );
  ND2 U898 ( .A(n736), .B(n764), .Z(n739) );
  NR2 U899 ( .A(n740), .B(n737), .Z(n738) );
  AO2 U900 ( .A(n837), .B(n740), .C(n739), .D(n738), .Z(n384) );
  IVP U901 ( .A(n741), .Z(n747) );
  AO2 U902 ( .A(n746), .B(n752), .C(n773), .D(n747), .Z(n745) );
  ND2 U903 ( .A(n747), .B(n753), .Z(n744) );
  NR2 U904 ( .A(n755), .B(n741), .Z(n742) );
  NR2 U905 ( .A(n757), .B(n742), .Z(n748) );
  NR2 U906 ( .A(n745), .B(n748), .Z(n743) );
  AO2 U907 ( .A(n838), .B(n745), .C(n744), .D(n743), .Z(n383) );
  AO2 U908 ( .A(n746), .B(n762), .C(n747), .D(n761), .Z(n751) );
  ND2 U909 ( .A(n747), .B(n764), .Z(n750) );
  NR2 U910 ( .A(n751), .B(n748), .Z(n749) );
  AO2 U911 ( .A(n839), .B(n751), .C(n750), .D(n749), .Z(n382) );
  IVP U912 ( .A(n754), .Z(n765) );
  AO2 U913 ( .A(n763), .B(n752), .C(n773), .D(n765), .Z(n760) );
  ND2 U914 ( .A(n765), .B(n753), .Z(n759) );
  NR2 U915 ( .A(n755), .B(n754), .Z(n756) );
  NR2 U916 ( .A(n757), .B(n756), .Z(n766) );
  NR2 U917 ( .A(n760), .B(n766), .Z(n758) );
  AO2 U918 ( .A(n853), .B(n760), .C(n759), .D(n758), .Z(n381) );
  AO2 U919 ( .A(n763), .B(n762), .C(n765), .D(n761), .Z(n769) );
  ND2 U920 ( .A(n765), .B(n764), .Z(n768) );
  NR2 U921 ( .A(n769), .B(n766), .Z(n767) );
  AO2 U922 ( .A(n854), .B(n769), .C(n768), .D(n767), .Z(n380) );
  NR2 U923 ( .A(mosi_send_sclk_o), .B(n771), .Z(n770) );
  AO1P U924 ( .A(n771), .B(n865), .C(ss_o), .D(n770), .Z(n811) );
  IVP U925 ( .A(n811), .Z(n785) );
  NR2 U926 ( .A(lsbfe_i), .B(n785), .Z(n781) );
  ND2 U927 ( .A(n781), .B(n867), .Z(n782) );
  NR2 U928 ( .A(\SHIFT_REG/count1 [1]), .B(n782), .Z(n772) );
  IVP U929 ( .A(n772), .Z(n784) );
  AO2 U930 ( .A(\SHIFT_REG/count1 [2]), .B(n772), .C(n784), .D(n855), .Z(n379)
         );
  ND2 U931 ( .A(n773), .B(n774), .Z(n777) );
  ND2 U932 ( .A(n774), .B(n856), .Z(n775) );
  ND2 U933 ( .A(\SHIFT_REG/count3 [0]), .B(n775), .Z(n776) );
  ND2 U934 ( .A(n777), .B(n776), .Z(n378) );
  NR2 U935 ( .A(\SHIFT_REG/count3 [1]), .B(n777), .Z(n780) );
  IVP U936 ( .A(n780), .Z(n779) );
  ND2 U937 ( .A(\SHIFT_REG/count3 [1]), .B(n777), .Z(n778) );
  ND2 U938 ( .A(n779), .B(n778), .Z(n377) );
  AO2 U939 ( .A(\SHIFT_REG/count3 [2]), .B(n780), .C(n779), .D(n872), .Z(n376)
         );
  AO7 U940 ( .A(n781), .B(n867), .C(n782), .Z(n375) );
  ND2 U941 ( .A(\SHIFT_REG/count1 [1]), .B(n782), .Z(n783) );
  ND2 U942 ( .A(n784), .B(n783), .Z(n374) );
  NR2 U943 ( .A(n785), .B(n856), .Z(n790) );
  ND2 U944 ( .A(\SHIFT_REG/count [0]), .B(n790), .Z(n794) );
  NR2 U945 ( .A(n866), .B(n794), .Z(n793) );
  EO1 U946 ( .A(\SHIFT_REG/count [2]), .B(n793), .C(n793), .D(
        \SHIFT_REG/count [2]), .Z(n373) );
  AO4 U947 ( .A(n788), .B(n787), .C(n786), .D(n864), .Z(n372) );
  EO1 U948 ( .A(n789), .B(n842), .C(n842), .D(n789), .Z(n370) );
  IVP U949 ( .A(n794), .Z(n792) );
  NR2 U950 ( .A(\SHIFT_REG/count [0]), .B(n790), .Z(n791) );
  NR2 U951 ( .A(n792), .B(n791), .Z(n369) );
  AO6 U952 ( .A(n866), .B(n794), .C(n793), .Z(n368) );
  AO2 U953 ( .A(\SHIFT_REG/count [2]), .B(\SHIFT_REG/shift_register [7]), .C(
        \SHIFT_REG/shift_register [3]), .D(n859), .Z(n796) );
  AO2 U954 ( .A(\SHIFT_REG/count [2]), .B(\SHIFT_REG/shift_register [6]), .C(
        \SHIFT_REG/shift_register [2]), .D(n859), .Z(n795) );
  AO2 U955 ( .A(\SHIFT_REG/count [0]), .B(n796), .C(n795), .D(n873), .Z(n800)
         );
  AO2 U956 ( .A(\SHIFT_REG/count [2]), .B(\SHIFT_REG/shift_register [5]), .C(
        \SHIFT_REG/shift_register [1]), .D(n859), .Z(n798) );
  AO2 U957 ( .A(\SHIFT_REG/count [2]), .B(\SHIFT_REG/shift_register [4]), .C(
        \SHIFT_REG/shift_register [0]), .D(n859), .Z(n797) );
  AO2 U958 ( .A(\SHIFT_REG/count [0]), .B(n798), .C(n797), .D(n873), .Z(n799)
         );
  AO2 U959 ( .A(\SHIFT_REG/count [1]), .B(n800), .C(n799), .D(n866), .Z(n808)
         );
  AO2 U960 ( .A(\SHIFT_REG/count1 [2]), .B(\SHIFT_REG/shift_register [7]), .C(
        \SHIFT_REG/shift_register [3]), .D(n855), .Z(n802) );
  AO2 U961 ( .A(\SHIFT_REG/count1 [2]), .B(\SHIFT_REG/shift_register [5]), .C(
        \SHIFT_REG/shift_register [1]), .D(n855), .Z(n801) );
  AO2 U962 ( .A(\SHIFT_REG/count1 [1]), .B(n802), .C(n801), .D(n874), .Z(n806)
         );
  AO2 U963 ( .A(\SHIFT_REG/count1 [2]), .B(\SHIFT_REG/shift_register [6]), .C(
        \SHIFT_REG/shift_register [2]), .D(n855), .Z(n804) );
  AO2 U964 ( .A(\SHIFT_REG/count1 [2]), .B(\SHIFT_REG/shift_register [4]), .C(
        \SHIFT_REG/shift_register [0]), .D(n855), .Z(n803) );
  AO2 U965 ( .A(\SHIFT_REG/count1 [1]), .B(n804), .C(n803), .D(n874), .Z(n805)
         );
  AO2 U966 ( .A(\SHIFT_REG/count1 [0]), .B(n806), .C(n805), .D(n867), .Z(n807)
         );
  AO2 U967 ( .A(lsbfe_i), .B(n808), .C(n807), .D(n856), .Z(n809) );
  ND2 U968 ( .A(n809), .B(n811), .Z(n810) );
  AO7 U969 ( .A(n811), .B(n880), .C(n810), .Z(n367) );
  NR2 U970 ( .A(n819), .B(n812), .Z(n814) );
  IVP U971 ( .A(n814), .Z(n813) );
  AO2 U972 ( .A(n814), .B(n820), .C(n843), .D(n813), .Z(n364) );
  IVP U973 ( .A(pwdata_i[2]), .Z(n830) );
  AO2 U974 ( .A(n814), .B(n830), .C(n851), .D(n813), .Z(n363) );
  AO2 U975 ( .A(n814), .B(n822), .C(n835), .D(n813), .Z(n362) );
  AO2 U976 ( .A(n814), .B(n823), .C(n868), .D(n813), .Z(n361) );
  EO1 U977 ( .A(n814), .B(n824), .C(sppr_i[2]), .D(n814), .Z(n360) );
  IVP U978 ( .A(pwdata_i[0]), .Z(n826) );
  AO2 U979 ( .A(n814), .B(n826), .C(n875), .D(n813), .Z(n359) );
  IVP U980 ( .A(n819), .Z(n828) );
  ND2 U981 ( .A(n828), .B(n815), .Z(n816) );
  IVP U982 ( .A(n816), .Z(n817) );
  EO1 U983 ( .A(n817), .B(n830), .C(\APB_INTERFACE/spi_cr2 [2]), .D(n817), .Z(
        n358) );
  EO1 U984 ( .A(n817), .B(n821), .C(\APB_INTERFACE/spi_cr2 [3]), .D(n817), .Z(
        n357) );
  AO2 U985 ( .A(n817), .B(n822), .C(n876), .D(n816), .Z(n356) );
  EO1 U986 ( .A(n817), .B(n826), .C(\APB_INTERFACE/spi_cr2_0 ), .D(n817), .Z(
        n355) );
  NR2 U987 ( .A(n819), .B(n818), .Z(n831) );
  EO1 U988 ( .A(n831), .B(n820), .C(\APB_INTERFACE/spi_cr1_1 ), .D(n831), .Z(
        n354) );
  IVP U989 ( .A(n831), .Z(n829) );
  AO2 U990 ( .A(n831), .B(n821), .C(n840), .D(n829), .Z(n353) );
  AO2 U991 ( .A(n831), .B(n822), .C(n846), .D(n829), .Z(n352) );
  AO2 U992 ( .A(n831), .B(n823), .C(n848), .D(n829), .Z(n351) );
  EO1 U993 ( .A(n831), .B(n824), .C(\APB_INTERFACE/spi_cr1 [6]), .D(n831), .Z(
        n350) );
  AO2 U994 ( .A(n831), .B(n825), .C(n877), .D(n829), .Z(n349) );
  AO2 U995 ( .A(n831), .B(n826), .C(n856), .D(n829), .Z(n348) );
  AO6 U996 ( .A(n828), .B(n836), .C(n827), .Z(n347) );
  AO2 U997 ( .A(n831), .B(n830), .C(n878), .D(n829), .Z(n338) );
endmodule

