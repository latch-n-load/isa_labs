/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : S-2021.06-SP4
// Date      : Fri Dec 20 19:42:13 2024
/////////////////////////////////////////////////////////////


module fpnew_top_DW01_add_4 ( A, B, CI, SUM, CO, rst_ni_INV, clk_i );
  input [13:0] A;
  input [13:0] B;
  output [13:0] SUM;
  input CI, rst_ni_INV, clk_i;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n30, n31;
  assign SUM[6] = A[6];
  assign SUM[5] = A[5];
  assign SUM[4] = A[4];
  assign SUM[3] = A[3];
  assign SUM[2] = A[2];
  assign SUM[1] = A[1];
  assign SUM[0] = A[0];

  INV_X1 U2 ( .A(n20), .ZN(n2) );
  INV_X1 U3 ( .A(n9), .ZN(n4) );
  INV_X1 U4 ( .A(n14), .ZN(n1) );
  INV_X1 U5 ( .A(n22), .ZN(n3) );
  INV_X1 U6 ( .A(n12), .ZN(n5) );
  NAND2_X1 U7 ( .A1(A[7]), .A2(B[7]), .ZN(n26) );
  XOR2_X1 U8 ( .A(n6), .B(n7), .Z(SUM[9]) );
  NOR2_X1 U9 ( .A1(n8), .A2(n9), .ZN(n7) );
  XOR2_X1 U10 ( .A(n10), .B(n26), .Z(SUM[8]) );
  NAND2_X1 U11 ( .A1(n5), .A2(n11), .ZN(n10) );
  XOR2_X1 U12 ( .A(B[7]), .B(A[7]), .Z(SUM[7]) );
  XOR2_X1 U13 ( .A(n13), .B(n30), .Z(SUM[13]) );
  OAI21_X1 U14 ( .B1(n14), .B2(n15), .A(n16), .ZN(n13) );
  XOR2_X1 U15 ( .A(n17), .B(n15), .Z(SUM[12]) );
  AOI21_X1 U16 ( .B1(n2), .B2(n18), .A(n19), .ZN(n15) );
  NAND2_X1 U17 ( .A1(n1), .A2(n16), .ZN(n17) );
  NAND2_X1 U18 ( .A1(B[12]), .A2(n31), .ZN(n16) );
  NOR2_X1 U19 ( .A1(B[12]), .A2(n31), .ZN(n14) );
  XOR2_X1 U20 ( .A(n18), .B(n21), .Z(SUM[11]) );
  NOR2_X1 U21 ( .A1(n19), .A2(n20), .ZN(n21) );
  NOR2_X1 U22 ( .A1(B[11]), .A2(A[11]), .ZN(n20) );
  AND2_X1 U23 ( .A1(B[11]), .A2(A[11]), .ZN(n19) );
  OAI21_X1 U24 ( .B1(n22), .B2(n23), .A(n24), .ZN(n18) );
  XOR2_X1 U25 ( .A(n25), .B(n23), .Z(SUM[10]) );
  AOI21_X1 U26 ( .B1(n6), .B2(n4), .A(n8), .ZN(n23) );
  AND2_X1 U27 ( .A1(B[9]), .A2(A[9]), .ZN(n8) );
  NOR2_X1 U28 ( .A1(B[9]), .A2(A[9]), .ZN(n9) );
  OAI21_X1 U29 ( .B1(n26), .B2(n12), .A(n11), .ZN(n6) );
  NAND2_X1 U30 ( .A1(B[8]), .A2(A[8]), .ZN(n11) );
  NOR2_X1 U31 ( .A1(B[8]), .A2(A[8]), .ZN(n12) );
  NAND2_X1 U32 ( .A1(n3), .A2(n24), .ZN(n25) );
  NAND2_X1 U33 ( .A1(B[10]), .A2(A[10]), .ZN(n24) );
  NOR2_X1 U34 ( .A1(B[10]), .A2(A[10]), .ZN(n22) );
  DFFR_X1 MY_CLK_r_REG154_S1 ( .D(A[12]), .CK(clk_i), .RN(rst_ni_INV), .Q(n31)
         );
  DFFR_X1 MY_CLK_r_REG155_S1 ( .D(B[13]), .CK(clk_i), .RN(rst_ni_INV), .Q(n30)
         );
endmodule


module fpnew_top_DW02_mult_0 ( A, B, TC, PRODUCT, rst_ni_INV, clk_i );
  input [7:0] A;
  input [7:0] B;
  output [15:0] PRODUCT;
  input TC, rst_ni_INV, clk_i;
  wire   ab_7__7_, ab_7__6_, ab_7__5_, ab_7__4_, ab_7__3_, ab_7__2_, ab_7__1_,
         ab_7__0_, ab_6__7_, ab_6__6_, ab_6__5_, ab_6__4_, ab_6__3_, ab_6__2_,
         ab_6__1_, ab_6__0_, ab_5__7_, ab_5__6_, ab_5__5_, ab_5__4_, ab_5__3_,
         ab_5__2_, ab_5__1_, ab_5__0_, ab_4__7_, ab_4__6_, ab_4__5_, ab_4__4_,
         ab_4__3_, ab_4__2_, ab_4__1_, ab_4__0_, ab_3__7_, ab_3__6_, ab_3__5_,
         ab_3__4_, ab_3__3_, ab_3__2_, ab_3__1_, ab_3__0_, ab_2__7_, ab_2__6_,
         ab_2__5_, ab_2__4_, ab_2__3_, ab_2__2_, ab_2__1_, ab_2__0_, ab_1__7_,
         ab_1__6_, ab_1__5_, ab_1__4_, ab_1__3_, ab_1__2_, ab_1__1_, ab_1__0_,
         ab_0__7_, ab_0__6_, ab_0__5_, ab_0__4_, ab_0__3_, ab_0__2_, ab_0__1_,
         CARRYB_7__6_, CARRYB_7__5_, CARRYB_7__4_, CARRYB_7__3_, CARRYB_7__2_,
         CARRYB_7__1_, CARRYB_7__0_, CARRYB_6__6_, CARRYB_6__5_, CARRYB_6__4_,
         CARRYB_6__3_, CARRYB_6__2_, CARRYB_6__1_, CARRYB_6__0_, CARRYB_5__6_,
         CARRYB_5__5_, CARRYB_5__4_, CARRYB_5__3_, CARRYB_5__2_, CARRYB_5__1_,
         CARRYB_5__0_, CARRYB_4__6_, CARRYB_4__5_, CARRYB_4__4_, CARRYB_4__3_,
         CARRYB_4__2_, CARRYB_4__1_, CARRYB_4__0_, CARRYB_3__6_, CARRYB_3__5_,
         CARRYB_3__4_, CARRYB_3__3_, CARRYB_3__2_, CARRYB_3__1_, CARRYB_3__0_,
         CARRYB_2__6_, CARRYB_2__5_, CARRYB_2__4_, CARRYB_2__3_, CARRYB_2__2_,
         CARRYB_2__1_, CARRYB_2__0_, SUMB_7__6_, SUMB_7__5_, SUMB_7__4_,
         SUMB_7__3_, SUMB_7__2_, SUMB_7__1_, SUMB_7__0_, SUMB_6__6_,
         SUMB_6__5_, SUMB_6__4_, SUMB_6__3_, SUMB_6__2_, SUMB_6__1_,
         SUMB_5__6_, SUMB_5__5_, SUMB_5__4_, SUMB_5__3_, SUMB_5__2_,
         SUMB_5__1_, SUMB_4__6_, SUMB_4__5_, SUMB_4__4_, SUMB_4__3_,
         SUMB_4__2_, SUMB_4__1_, SUMB_3__6_, SUMB_3__5_, SUMB_3__4_,
         SUMB_3__3_, SUMB_3__2_, SUMB_3__1_, SUMB_2__6_, SUMB_2__5_,
         SUMB_2__4_, SUMB_2__3_, SUMB_2__2_, SUMB_2__1_, A1_4_, A1_3_, A1_2_,
         A1_1_, A1_0_, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14,
         n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44, n45, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77,
         n78, n79, n80, n81, n82;

  FA_X1 S4_0 ( .A(n79), .B(n73), .CI(n71), .CO(CARRYB_7__0_), .S(SUMB_7__0_)
         );
  FA_X1 S4_1 ( .A(n80), .B(n72), .CI(n69), .CO(CARRYB_7__1_), .S(SUMB_7__1_)
         );
  FA_X1 S4_2 ( .A(n81), .B(n70), .CI(n67), .CO(CARRYB_7__2_), .S(SUMB_7__2_)
         );
  FA_X1 S4_3 ( .A(n82), .B(n68), .CI(n66), .CO(CARRYB_7__3_), .S(SUMB_7__3_)
         );
  FA_X1 S4_4 ( .A(ab_7__4_), .B(CARRYB_6__4_), .CI(SUMB_6__5_), .CO(
        CARRYB_7__4_), .S(SUMB_7__4_) );
  FA_X1 S4_5 ( .A(ab_7__5_), .B(CARRYB_6__5_), .CI(SUMB_6__6_), .CO(
        CARRYB_7__5_), .S(SUMB_7__5_) );
  FA_X1 S5_6 ( .A(ab_7__6_), .B(CARRYB_6__6_), .CI(ab_6__7_), .CO(CARRYB_7__6_), .S(SUMB_7__6_) );
  FA_X1 S1_6_0 ( .A(ab_6__0_), .B(CARRYB_5__0_), .CI(SUMB_5__1_), .CO(
        CARRYB_6__0_), .S(A1_4_) );
  FA_X1 S2_6_1 ( .A(ab_6__1_), .B(CARRYB_5__1_), .CI(SUMB_5__2_), .CO(
        CARRYB_6__1_), .S(SUMB_6__1_) );
  FA_X1 S2_6_2 ( .A(ab_6__2_), .B(CARRYB_5__2_), .CI(SUMB_5__3_), .CO(
        CARRYB_6__2_), .S(SUMB_6__2_) );
  FA_X1 S2_6_3 ( .A(ab_6__3_), .B(CARRYB_5__3_), .CI(SUMB_5__4_), .CO(
        CARRYB_6__3_), .S(SUMB_6__3_) );
  FA_X1 S2_6_4 ( .A(ab_6__4_), .B(CARRYB_5__4_), .CI(SUMB_5__5_), .CO(
        CARRYB_6__4_), .S(SUMB_6__4_) );
  FA_X1 S2_6_5 ( .A(ab_6__5_), .B(CARRYB_5__5_), .CI(SUMB_5__6_), .CO(
        CARRYB_6__5_), .S(SUMB_6__5_) );
  FA_X1 S3_6_6 ( .A(ab_6__6_), .B(CARRYB_5__6_), .CI(ab_5__7_), .CO(
        CARRYB_6__6_), .S(SUMB_6__6_) );
  FA_X1 S1_5_0 ( .A(ab_5__0_), .B(CARRYB_4__0_), .CI(SUMB_4__1_), .CO(
        CARRYB_5__0_), .S(A1_3_) );
  FA_X1 S2_5_1 ( .A(ab_5__1_), .B(CARRYB_4__1_), .CI(SUMB_4__2_), .CO(
        CARRYB_5__1_), .S(SUMB_5__1_) );
  FA_X1 S2_5_2 ( .A(ab_5__2_), .B(CARRYB_4__2_), .CI(SUMB_4__3_), .CO(
        CARRYB_5__2_), .S(SUMB_5__2_) );
  FA_X1 S2_5_3 ( .A(ab_5__3_), .B(CARRYB_4__3_), .CI(SUMB_4__4_), .CO(
        CARRYB_5__3_), .S(SUMB_5__3_) );
  FA_X1 S2_5_4 ( .A(ab_5__4_), .B(CARRYB_4__4_), .CI(SUMB_4__5_), .CO(
        CARRYB_5__4_), .S(SUMB_5__4_) );
  FA_X1 S2_5_5 ( .A(ab_5__5_), .B(CARRYB_4__5_), .CI(SUMB_4__6_), .CO(
        CARRYB_5__5_), .S(SUMB_5__5_) );
  FA_X1 S3_5_6 ( .A(ab_5__6_), .B(CARRYB_4__6_), .CI(ab_4__7_), .CO(
        CARRYB_5__6_), .S(SUMB_5__6_) );
  FA_X1 S1_4_0 ( .A(ab_4__0_), .B(CARRYB_3__0_), .CI(SUMB_3__1_), .CO(
        CARRYB_4__0_), .S(A1_2_) );
  FA_X1 S2_4_1 ( .A(ab_4__1_), .B(CARRYB_3__1_), .CI(SUMB_3__2_), .CO(
        CARRYB_4__1_), .S(SUMB_4__1_) );
  FA_X1 S2_4_2 ( .A(ab_4__2_), .B(CARRYB_3__2_), .CI(SUMB_3__3_), .CO(
        CARRYB_4__2_), .S(SUMB_4__2_) );
  FA_X1 S2_4_3 ( .A(ab_4__3_), .B(CARRYB_3__3_), .CI(SUMB_3__4_), .CO(
        CARRYB_4__3_), .S(SUMB_4__3_) );
  FA_X1 S2_4_4 ( .A(ab_4__4_), .B(CARRYB_3__4_), .CI(SUMB_3__5_), .CO(
        CARRYB_4__4_), .S(SUMB_4__4_) );
  FA_X1 S2_4_5 ( .A(ab_4__5_), .B(CARRYB_3__5_), .CI(SUMB_3__6_), .CO(
        CARRYB_4__5_), .S(SUMB_4__5_) );
  FA_X1 S3_4_6 ( .A(ab_4__6_), .B(CARRYB_3__6_), .CI(ab_3__7_), .CO(
        CARRYB_4__6_), .S(SUMB_4__6_) );
  FA_X1 S1_3_0 ( .A(ab_3__0_), .B(CARRYB_2__0_), .CI(SUMB_2__1_), .CO(
        CARRYB_3__0_), .S(A1_1_) );
  FA_X1 S2_3_1 ( .A(ab_3__1_), .B(CARRYB_2__1_), .CI(SUMB_2__2_), .CO(
        CARRYB_3__1_), .S(SUMB_3__1_) );
  FA_X1 S2_3_2 ( .A(ab_3__2_), .B(CARRYB_2__2_), .CI(SUMB_2__3_), .CO(
        CARRYB_3__2_), .S(SUMB_3__2_) );
  FA_X1 S2_3_3 ( .A(ab_3__3_), .B(CARRYB_2__3_), .CI(SUMB_2__4_), .CO(
        CARRYB_3__3_), .S(SUMB_3__3_) );
  FA_X1 S2_3_4 ( .A(ab_3__4_), .B(CARRYB_2__4_), .CI(SUMB_2__5_), .CO(
        CARRYB_3__4_), .S(SUMB_3__4_) );
  FA_X1 S2_3_5 ( .A(ab_3__5_), .B(CARRYB_2__5_), .CI(SUMB_2__6_), .CO(
        CARRYB_3__5_), .S(SUMB_3__5_) );
  FA_X1 S3_3_6 ( .A(ab_3__6_), .B(CARRYB_2__6_), .CI(ab_2__7_), .CO(
        CARRYB_3__6_), .S(SUMB_3__6_) );
  FA_X1 S1_2_0 ( .A(ab_2__0_), .B(n14), .CI(n7), .CO(CARRYB_2__0_), .S(A1_0_)
         );
  FA_X1 S2_2_1 ( .A(ab_2__1_), .B(n13), .CI(n6), .CO(CARRYB_2__1_), .S(
        SUMB_2__1_) );
  FA_X1 S2_2_2 ( .A(ab_2__2_), .B(n12), .CI(n5), .CO(CARRYB_2__2_), .S(
        SUMB_2__2_) );
  FA_X1 S2_2_3 ( .A(ab_2__3_), .B(n11), .CI(n4), .CO(CARRYB_2__3_), .S(
        SUMB_2__3_) );
  FA_X1 S2_2_4 ( .A(ab_2__4_), .B(n10), .CI(n3), .CO(CARRYB_2__4_), .S(
        SUMB_2__4_) );
  FA_X1 S2_2_5 ( .A(ab_2__5_), .B(n9), .CI(n2), .CO(CARRYB_2__5_), .S(
        SUMB_2__5_) );
  FA_X1 S3_2_6 ( .A(ab_2__6_), .B(n8), .CI(ab_1__7_), .CO(CARRYB_2__6_), .S(
        SUMB_2__6_) );
  XOR2_X1 U2 ( .A(ab_1__6_), .B(ab_0__7_), .Z(n2) );
  XOR2_X1 U3 ( .A(ab_1__5_), .B(ab_0__6_), .Z(n3) );
  XOR2_X1 U4 ( .A(ab_1__4_), .B(ab_0__5_), .Z(n4) );
  XOR2_X1 U5 ( .A(ab_1__3_), .B(ab_0__4_), .Z(n5) );
  XOR2_X1 U6 ( .A(ab_1__2_), .B(ab_0__3_), .Z(n6) );
  XOR2_X1 U7 ( .A(ab_1__1_), .B(ab_0__2_), .Z(n7) );
  AND2_X1 U8 ( .A1(ab_0__7_), .A2(ab_1__6_), .ZN(n8) );
  AND2_X1 U9 ( .A1(ab_0__6_), .A2(ab_1__5_), .ZN(n9) );
  AND2_X1 U10 ( .A1(ab_0__5_), .A2(ab_1__4_), .ZN(n10) );
  AND2_X1 U11 ( .A1(ab_0__4_), .A2(ab_1__3_), .ZN(n11) );
  AND2_X1 U12 ( .A1(ab_0__3_), .A2(ab_1__2_), .ZN(n12) );
  AND2_X1 U13 ( .A1(ab_0__2_), .A2(ab_1__1_), .ZN(n13) );
  AND2_X1 U14 ( .A1(ab_0__1_), .A2(ab_1__0_), .ZN(n14) );
  AND2_X1 U15 ( .A1(CARRYB_7__6_), .A2(ab_7__7_), .ZN(n15) );
  AND2_X1 U16 ( .A1(CARRYB_7__0_), .A2(SUMB_7__1_), .ZN(n16) );
  XOR2_X1 U17 ( .A(CARRYB_7__1_), .B(SUMB_7__2_), .Z(n17) );
  XOR2_X1 U18 ( .A(CARRYB_7__2_), .B(SUMB_7__3_), .Z(n18) );
  AND2_X1 U19 ( .A1(CARRYB_7__1_), .A2(SUMB_7__2_), .ZN(n19) );
  XOR2_X1 U20 ( .A(CARRYB_7__3_), .B(n77), .Z(n20) );
  AND2_X1 U21 ( .A1(CARRYB_7__2_), .A2(SUMB_7__3_), .ZN(n21) );
  XOR2_X1 U22 ( .A(n78), .B(n75), .Z(n22) );
  XOR2_X1 U23 ( .A(n76), .B(n74), .Z(n23) );
  AND2_X1 U24 ( .A1(CARRYB_7__3_), .A2(n77), .ZN(n24) );
  AND2_X1 U25 ( .A1(n78), .A2(n75), .ZN(n25) );
  XOR2_X1 U26 ( .A(CARRYB_7__0_), .B(SUMB_7__1_), .Z(n26) );
  XOR2_X1 U27 ( .A(CARRYB_7__6_), .B(ab_7__7_), .Z(n27) );
  AND2_X1 U28 ( .A1(n76), .A2(n74), .ZN(n28) );
  XOR2_X1 U29 ( .A(ab_1__0_), .B(ab_0__1_), .Z(PRODUCT[1]) );
  INV_X1 U30 ( .A(A[4]), .ZN(n34) );
  INV_X1 U31 ( .A(A[5]), .ZN(n33) );
  INV_X1 U32 ( .A(A[6]), .ZN(n32) );
  INV_X1 U33 ( .A(A[0]), .ZN(n38) );
  INV_X1 U34 ( .A(A[1]), .ZN(n37) );
  INV_X1 U35 ( .A(A[2]), .ZN(n36) );
  INV_X1 U36 ( .A(B[6]), .ZN(n39) );
  INV_X1 U37 ( .A(B[5]), .ZN(n40) );
  INV_X1 U38 ( .A(A[3]), .ZN(n35) );
  INV_X1 U39 ( .A(B[4]), .ZN(n41) );
  INV_X1 U40 ( .A(B[3]), .ZN(n42) );
  INV_X1 U41 ( .A(B[2]), .ZN(n43) );
  INV_X1 U42 ( .A(B[1]), .ZN(n44) );
  INV_X1 U43 ( .A(A[7]), .ZN(n30) );
  INV_X1 U44 ( .A(B[0]), .ZN(n45) );
  NOR2_X1 U47 ( .A1(n30), .A2(n31), .ZN(ab_7__7_) );
  NOR2_X1 U48 ( .A1(n30), .A2(n39), .ZN(ab_7__6_) );
  NOR2_X1 U49 ( .A1(n30), .A2(n40), .ZN(ab_7__5_) );
  NOR2_X1 U50 ( .A1(n30), .A2(n41), .ZN(ab_7__4_) );
  NOR2_X1 U51 ( .A1(n30), .A2(n42), .ZN(ab_7__3_) );
  NOR2_X1 U52 ( .A1(n30), .A2(n43), .ZN(ab_7__2_) );
  NOR2_X1 U53 ( .A1(n30), .A2(n44), .ZN(ab_7__1_) );
  NOR2_X1 U54 ( .A1(n30), .A2(n45), .ZN(ab_7__0_) );
  NOR2_X1 U55 ( .A1(n31), .A2(n32), .ZN(ab_6__7_) );
  NOR2_X1 U56 ( .A1(n39), .A2(n32), .ZN(ab_6__6_) );
  NOR2_X1 U57 ( .A1(n40), .A2(n32), .ZN(ab_6__5_) );
  NOR2_X1 U58 ( .A1(n41), .A2(n32), .ZN(ab_6__4_) );
  NOR2_X1 U59 ( .A1(n42), .A2(n32), .ZN(ab_6__3_) );
  NOR2_X1 U60 ( .A1(n43), .A2(n32), .ZN(ab_6__2_) );
  NOR2_X1 U61 ( .A1(n44), .A2(n32), .ZN(ab_6__1_) );
  NOR2_X1 U62 ( .A1(n45), .A2(n32), .ZN(ab_6__0_) );
  NOR2_X1 U63 ( .A1(n31), .A2(n33), .ZN(ab_5__7_) );
  NOR2_X1 U64 ( .A1(n39), .A2(n33), .ZN(ab_5__6_) );
  NOR2_X1 U65 ( .A1(n40), .A2(n33), .ZN(ab_5__5_) );
  NOR2_X1 U66 ( .A1(n41), .A2(n33), .ZN(ab_5__4_) );
  NOR2_X1 U67 ( .A1(n42), .A2(n33), .ZN(ab_5__3_) );
  NOR2_X1 U68 ( .A1(n43), .A2(n33), .ZN(ab_5__2_) );
  NOR2_X1 U69 ( .A1(n44), .A2(n33), .ZN(ab_5__1_) );
  NOR2_X1 U70 ( .A1(n45), .A2(n33), .ZN(ab_5__0_) );
  NOR2_X1 U71 ( .A1(n31), .A2(n34), .ZN(ab_4__7_) );
  NOR2_X1 U72 ( .A1(n39), .A2(n34), .ZN(ab_4__6_) );
  NOR2_X1 U73 ( .A1(n40), .A2(n34), .ZN(ab_4__5_) );
  NOR2_X1 U74 ( .A1(n41), .A2(n34), .ZN(ab_4__4_) );
  NOR2_X1 U75 ( .A1(n42), .A2(n34), .ZN(ab_4__3_) );
  NOR2_X1 U76 ( .A1(n43), .A2(n34), .ZN(ab_4__2_) );
  NOR2_X1 U77 ( .A1(n44), .A2(n34), .ZN(ab_4__1_) );
  NOR2_X1 U78 ( .A1(n45), .A2(n34), .ZN(ab_4__0_) );
  NOR2_X1 U79 ( .A1(n31), .A2(n35), .ZN(ab_3__7_) );
  NOR2_X1 U80 ( .A1(n39), .A2(n35), .ZN(ab_3__6_) );
  NOR2_X1 U81 ( .A1(n40), .A2(n35), .ZN(ab_3__5_) );
  NOR2_X1 U82 ( .A1(n41), .A2(n35), .ZN(ab_3__4_) );
  NOR2_X1 U83 ( .A1(n42), .A2(n35), .ZN(ab_3__3_) );
  NOR2_X1 U84 ( .A1(n43), .A2(n35), .ZN(ab_3__2_) );
  NOR2_X1 U85 ( .A1(n44), .A2(n35), .ZN(ab_3__1_) );
  NOR2_X1 U86 ( .A1(n45), .A2(n35), .ZN(ab_3__0_) );
  NOR2_X1 U87 ( .A1(n31), .A2(n36), .ZN(ab_2__7_) );
  NOR2_X1 U88 ( .A1(n39), .A2(n36), .ZN(ab_2__6_) );
  NOR2_X1 U89 ( .A1(n40), .A2(n36), .ZN(ab_2__5_) );
  NOR2_X1 U90 ( .A1(n41), .A2(n36), .ZN(ab_2__4_) );
  NOR2_X1 U91 ( .A1(n42), .A2(n36), .ZN(ab_2__3_) );
  NOR2_X1 U92 ( .A1(n43), .A2(n36), .ZN(ab_2__2_) );
  NOR2_X1 U93 ( .A1(n44), .A2(n36), .ZN(ab_2__1_) );
  NOR2_X1 U94 ( .A1(n45), .A2(n36), .ZN(ab_2__0_) );
  NOR2_X1 U95 ( .A1(n31), .A2(n37), .ZN(ab_1__7_) );
  NOR2_X1 U96 ( .A1(n39), .A2(n37), .ZN(ab_1__6_) );
  NOR2_X1 U97 ( .A1(n40), .A2(n37), .ZN(ab_1__5_) );
  NOR2_X1 U98 ( .A1(n41), .A2(n37), .ZN(ab_1__4_) );
  NOR2_X1 U99 ( .A1(n42), .A2(n37), .ZN(ab_1__3_) );
  NOR2_X1 U100 ( .A1(n43), .A2(n37), .ZN(ab_1__2_) );
  NOR2_X1 U101 ( .A1(n44), .A2(n37), .ZN(ab_1__1_) );
  NOR2_X1 U102 ( .A1(n45), .A2(n37), .ZN(ab_1__0_) );
  NOR2_X1 U103 ( .A1(n31), .A2(n38), .ZN(ab_0__7_) );
  NOR2_X1 U104 ( .A1(n39), .A2(n38), .ZN(ab_0__6_) );
  NOR2_X1 U105 ( .A1(n40), .A2(n38), .ZN(ab_0__5_) );
  NOR2_X1 U106 ( .A1(n41), .A2(n38), .ZN(ab_0__4_) );
  NOR2_X1 U107 ( .A1(n42), .A2(n38), .ZN(ab_0__3_) );
  NOR2_X1 U108 ( .A1(n43), .A2(n38), .ZN(ab_0__2_) );
  NOR2_X1 U109 ( .A1(n44), .A2(n38), .ZN(ab_0__1_) );
  NOR2_X1 U110 ( .A1(n45), .A2(n38), .ZN(PRODUCT[0]) );
  DFFR_X1 MY_CLK_r_REG205_S1 ( .D(ab_7__3_), .CK(clk_i), .RN(rst_ni_INV), .Q(
        n82) );
  DFFR_X1 MY_CLK_r_REG208_S1 ( .D(ab_7__2_), .CK(clk_i), .RN(rst_ni_INV), .Q(
        n81) );
  DFFR_X1 MY_CLK_r_REG211_S1 ( .D(ab_7__1_), .CK(clk_i), .RN(rst_ni_INV), .Q(
        n80) );
  DFFR_X1 MY_CLK_r_REG214_S1 ( .D(ab_7__0_), .CK(clk_i), .RN(rst_ni_INV), .Q(
        n79) );
  DFFR_X1 MY_CLK_r_REG149_S1 ( .D(CARRYB_7__4_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n78) );
  DFFR_X1 MY_CLK_r_REG150_S1 ( .D(SUMB_7__4_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n77) );
  DFFR_X1 MY_CLK_r_REG151_S1 ( .D(CARRYB_7__5_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n76) );
  DFFR_X1 MY_CLK_r_REG152_S1 ( .D(SUMB_7__5_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n75) );
  DFFR_X1 MY_CLK_r_REG153_S1 ( .D(SUMB_7__6_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n74) );
  DFFR_X1 MY_CLK_r_REG197_S1 ( .D(CARRYB_6__0_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n73) );
  DFFR_X1 MY_CLK_r_REG156_S1 ( .D(CARRYB_6__1_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n72) );
  DFFR_X1 MY_CLK_r_REG157_S1 ( .D(SUMB_6__1_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n71) );
  DFFR_X1 MY_CLK_r_REG144_S1 ( .D(CARRYB_6__2_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n70) );
  DFFR_X1 MY_CLK_r_REG145_S1 ( .D(SUMB_6__2_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n69) );
  DFFR_X1 MY_CLK_r_REG146_S1 ( .D(CARRYB_6__3_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n68) );
  DFFR_X1 MY_CLK_r_REG147_S1 ( .D(SUMB_6__3_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n67) );
  DFFR_X1 MY_CLK_r_REG148_S1 ( .D(SUMB_6__4_), .CK(clk_i), .RN(rst_ni_INV), 
        .Q(n66) );
  fpnew_top_DW01_add_4 FS_1 ( .A({1'b0, n27, n23, n22, n20, n18, n17, n26, 
        SUMB_7__0_, A1_4_, A1_3_, A1_2_, A1_1_, A1_0_}), .B({n15, n28, n25, 
        n24, n21, n19, n16, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .CI(
        1'b0), .SUM(PRODUCT[15:2]), .rst_ni_INV(rst_ni_INV), .clk_i(clk_i) );
  INV_X1 U45 ( .A(B[7]), .ZN(n31) );
endmodule


module fpnew_top_DW01_inc_2 ( A, SUM, rst_ni_INV, clk_i );
  input [9:0] A;
  output [9:0] SUM;
  input rst_ni_INV, clk_i;
  wire   n5, n6;
  wire   [9:2] carry;

  HA_X1 U1_1_8 ( .A(A[8]), .B(carry[8]), .CO(carry[9]), .S(SUM[8]) );
  HA_X1 U1_1_7 ( .A(A[7]), .B(carry[7]), .CO(carry[8]), .S(SUM[7]) );
  HA_X1 U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  HA_X1 U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  HA_X1 U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  HA_X1 U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  HA_X1 U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  HA_X1 U1_1_1 ( .A(n6), .B(n5), .CO(carry[2]), .S(SUM[1]) );
  XOR2_X1 U2 ( .A(carry[9]), .B(A[9]), .Z(SUM[9]) );
  DFFR_X1 MY_CLK_r_REG12_S2 ( .D(A[1]), .CK(clk_i), .RN(rst_ni_INV), .Q(n6) );
  DFFR_X1 MY_CLK_r_REG11_S2 ( .D(A[0]), .CK(clk_i), .RN(rst_ni_INV), .Q(n5), 
        .QN(SUM[0]) );
endmodule


module fpnew_top_DW01_sub_6 ( A, B, CI, DIFF, CO, rst_ni_INV, clk_i );
  input [9:0] A;
  input [9:0] B;
  output [9:0] DIFF;
  input CI, rst_ni_INV, clk_i;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n8, n9, n11, n13, n14, n15, n16, n17, n19,
         n21, n22, n23, n24, n25, n27, n29, n30, n31, n32, n33, n35, n37, n38,
         n39, n40, n41, n43, n45, n47, n49, n50, n51, n52, n53, n54, n55, n56,
         n57, n58, n96, n97, n98, n99, n100, n101, n104;

  AOI21_X1 U72 ( .B1(n99), .B2(n22), .A(n19), .ZN(n96) );
  OAI21_X1 U73 ( .B1(n31), .B2(n33), .A(n32), .ZN(n30) );
  XOR2_X1 U74 ( .A(n97), .B(n38), .Z(DIFF[2]) );
  AND2_X1 U75 ( .A1(n98), .A2(n37), .ZN(n97) );
  OR2_X1 U76 ( .A1(n56), .A2(A[2]), .ZN(n98) );
  OR2_X1 U77 ( .A1(n52), .A2(A[6]), .ZN(n99) );
  NOR2_X1 U78 ( .A1(n57), .A2(A[1]), .ZN(n39) );
  OR2_X1 U79 ( .A1(n54), .A2(A[4]), .ZN(n100) );
  NOR2_X1 U80 ( .A1(n53), .A2(A[5]), .ZN(n23) );
  NAND2_X1 U81 ( .A1(n53), .A2(A[5]), .ZN(n24) );
  OR2_X1 U82 ( .A1(n50), .A2(A[8]), .ZN(n101) );
  NOR2_X1 U83 ( .A1(n51), .A2(A[7]), .ZN(n15) );
  AOI21_X1 U84 ( .B1(n98), .B2(n38), .A(n35), .ZN(n33) );
  INV_X1 U85 ( .A(n37), .ZN(n35) );
  XNOR2_X1 U86 ( .A(n1), .B(n14), .ZN(DIFF[8]) );
  NAND2_X1 U87 ( .A1(n101), .A2(n13), .ZN(n1) );
  AOI21_X1 U88 ( .B1(n22), .B2(n99), .A(n19), .ZN(n17) );
  INV_X1 U89 ( .A(n21), .ZN(n19) );
  AOI21_X1 U90 ( .B1(n100), .B2(n30), .A(n27), .ZN(n25) );
  INV_X1 U91 ( .A(n29), .ZN(n27) );
  OAI21_X1 U92 ( .B1(n23), .B2(n25), .A(n24), .ZN(n22) );
  OAI21_X1 U93 ( .B1(n15), .B2(n17), .A(n16), .ZN(n14) );
  INV_X1 U94 ( .A(B[2]), .ZN(n56) );
  OAI21_X1 U95 ( .B1(n39), .B2(n41), .A(n40), .ZN(n38) );
  INV_X1 U96 ( .A(B[4]), .ZN(n54) );
  INV_X1 U97 ( .A(B[3]), .ZN(n55) );
  INV_X1 U98 ( .A(B[6]), .ZN(n52) );
  XOR2_X1 U99 ( .A(n2), .B(n96), .Z(DIFF[7]) );
  NAND2_X1 U100 ( .A1(n43), .A2(n16), .ZN(n2) );
  INV_X1 U101 ( .A(n15), .ZN(n43) );
  INV_X1 U102 ( .A(B[5]), .ZN(n53) );
  XNOR2_X1 U103 ( .A(n3), .B(n22), .ZN(DIFF[6]) );
  NAND2_X1 U104 ( .A1(n99), .A2(n21), .ZN(n3) );
  XOR2_X1 U105 ( .A(n4), .B(n25), .Z(DIFF[5]) );
  NAND2_X1 U106 ( .A1(n45), .A2(n24), .ZN(n4) );
  INV_X1 U107 ( .A(n23), .ZN(n45) );
  XNOR2_X1 U108 ( .A(n5), .B(n30), .ZN(DIFF[4]) );
  NAND2_X1 U109 ( .A1(n100), .A2(n29), .ZN(n5) );
  XOR2_X1 U110 ( .A(n6), .B(n33), .Z(DIFF[3]) );
  NAND2_X1 U111 ( .A1(n47), .A2(n32), .ZN(n6) );
  INV_X1 U112 ( .A(n31), .ZN(n47) );
  XOR2_X1 U113 ( .A(n8), .B(n41), .Z(DIFF[1]) );
  NAND2_X1 U114 ( .A1(n49), .A2(n40), .ZN(n8) );
  INV_X1 U115 ( .A(n39), .ZN(n49) );
  NAND2_X1 U116 ( .A1(n56), .A2(A[2]), .ZN(n37) );
  INV_X1 U117 ( .A(n13), .ZN(n11) );
  INV_X1 U118 ( .A(B[1]), .ZN(n57) );
  NAND2_X1 U119 ( .A1(n57), .A2(A[1]), .ZN(n40) );
  NAND2_X1 U120 ( .A1(n54), .A2(A[4]), .ZN(n29) );
  NOR2_X1 U121 ( .A1(n55), .A2(A[3]), .ZN(n31) );
  NAND2_X1 U122 ( .A1(n52), .A2(A[6]), .ZN(n21) );
  NAND2_X1 U123 ( .A1(n55), .A2(A[3]), .ZN(n32) );
  INV_X1 U124 ( .A(B[8]), .ZN(n50) );
  INV_X1 U125 ( .A(B[7]), .ZN(n51) );
  NOR2_X1 U126 ( .A1(n58), .A2(A[0]), .ZN(n41) );
  INV_X1 U127 ( .A(B[0]), .ZN(n58) );
  NAND2_X1 U128 ( .A1(n50), .A2(A[8]), .ZN(n13) );
  NAND2_X1 U129 ( .A1(n51), .A2(A[7]), .ZN(n16) );
  XNOR2_X1 U130 ( .A(n58), .B(A[0]), .ZN(DIFF[0]) );
  XOR2_X1 U131 ( .A(n104), .B(B[9]), .Z(DIFF[9]) );
  AOI21_X1 U132 ( .B1(n14), .B2(n101), .A(n11), .ZN(n9) );
  DFFS_X1 MY_CLK_r_REG70_S1 ( .D(n9), .CK(clk_i), .SN(rst_ni_INV), .Q(n104) );
endmodule


module fpnew_top_DW01_add_9 ( A, B, CI, SUM, CO, rst_ni_INV, clk_i );
  input [28:0] A;
  input [28:0] B;
  output [28:0] SUM;
  input CI, rst_ni_INV, clk_i;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n24, n25, n26, n27, n28, n29, n31, n32, n33, n34, n35, n36, n37,
         n38, n39, n41, n42, n43, n44, n48, n49, n50, n51, n52, n53, n56, n58,
         n59, n60, n61, n63, n66, n69, n70, n71, n72, n73, n74, n76, n77, n78,
         n79, n81, n84, n85, n86, n87, n88, n91, n93, n94, n95, n96, n98, n101,
         n103, n106, n108, n109, n110, n111, n112, n113, n114, n115, n116,
         n117, n118, n119, n120, n121, n122, n123, n124, n125, n126, n127,
         n128, n130, n131, n132, n133, n134, n135, n138, n139, n140, n141,
         n142, n143, n144, n145, n146, n147, n148, n149, n150, n151, n154,
         n155, n156, n157, n158, n159, n160, n161, n162, n163, n164, n165,
         n166, n167, n168, n169, n170, n175, n176, n177, n178, n179, n180,
         n181, n182, n183, n184, n185, n186, n187, n188, n189, n190, n191,
         n192, n193, n194, n195, n196, n197, n198, n199, n200, n201, n202,
         n203, n204, n205, n206, n207, n208, n209, n210, n211, n212, n213,
         n214, n215, n217, n218, n219, n220, n222, n224, n226, n227, n228,
         n229, n230, n232, n233, n329, n330, n331, n341, n342, n343, n344,
         n345, n346, n347;

  NOR2_X1 U269 ( .A1(A[15]), .A2(B[15]), .ZN(n122) );
  XNOR2_X1 U270 ( .A(n66), .B(n63), .ZN(SUM[22]) );
  OR2_X1 U271 ( .A1(n71), .A2(n24), .ZN(n329) );
  OR2_X1 U272 ( .A1(n24), .A2(n72), .ZN(n330) );
  OR2_X1 U273 ( .A1(B[0]), .A2(CI), .ZN(n331) );
  AOI21_X1 U276 ( .B1(n158), .B2(n177), .A(n159), .ZN(n157) );
  NOR2_X1 U277 ( .A1(A[14]), .A2(B[14]), .ZN(n131) );
  NOR2_X1 U278 ( .A1(A[11]), .A2(B[11]), .ZN(n160) );
  NOR2_X1 U279 ( .A1(n91), .A2(n74), .ZN(n73) );
  NOR2_X1 U280 ( .A1(A[12]), .A2(B[12]), .ZN(n149) );
  NOR2_X1 U281 ( .A1(A[16]), .A2(B[16]), .ZN(n113) );
  NAND2_X1 U282 ( .A1(n38), .A2(n25), .ZN(n24) );
  NOR2_X1 U283 ( .A1(A[10]), .A2(B[10]), .ZN(n167) );
  NOR2_X1 U284 ( .A1(A[17]), .A2(B[17]), .ZN(n110) );
  NOR2_X1 U286 ( .A1(A[9]), .A2(B[9]), .ZN(n178) );
  NOR2_X1 U287 ( .A1(n343), .A2(B[4]), .ZN(n202) );
  NOR2_X1 U288 ( .A1(n345), .A2(B[6]), .ZN(n192) );
  NOR2_X1 U289 ( .A1(n341), .A2(B[2]), .ZN(n211) );
  NOR2_X1 U290 ( .A1(n346), .A2(B[7]), .ZN(n189) );
  NOR2_X1 U291 ( .A1(n347), .A2(B[8]), .ZN(n181) );
  NAND2_X1 U293 ( .A1(n154), .A2(n147), .ZN(n145) );
  NAND2_X1 U295 ( .A1(n127), .A2(n154), .ZN(n125) );
  AOI21_X1 U296 ( .B1(n155), .B2(n140), .A(n141), .ZN(n135) );
  INV_X1 U299 ( .A(n141), .ZN(n139) );
  NAND2_X1 U300 ( .A1(n154), .A2(n140), .ZN(n134) );
  NOR2_X1 U301 ( .A1(n138), .A2(n131), .ZN(n127) );
  INV_X1 U302 ( .A(n140), .ZN(n138) );
  NOR2_X1 U303 ( .A1(n71), .A2(n37), .ZN(n35) );
  NOR2_X1 U304 ( .A1(n71), .A2(n56), .ZN(n52) );
  NOR2_X1 U305 ( .A1(n72), .A2(n37), .ZN(n36) );
  NOR2_X1 U306 ( .A1(n72), .A2(n56), .ZN(n53) );
  INV_X1 U307 ( .A(n71), .ZN(n69) );
  INV_X1 U308 ( .A(n72), .ZN(n70) );
  NOR2_X1 U309 ( .A1(n106), .A2(n91), .ZN(n87) );
  NOR2_X1 U310 ( .A1(n103), .A2(n91), .ZN(n88) );
  OAI21_X1 U313 ( .B1(n1), .B2(n329), .A(n330), .ZN(SUM[28]) );
  XNOR2_X1 U314 ( .A(n144), .B(n6), .ZN(SUM[13]) );
  NAND2_X1 U315 ( .A1(n222), .A2(n143), .ZN(n6) );
  OAI21_X1 U316 ( .B1(n183), .B2(n145), .A(n146), .ZN(n144) );
  INV_X1 U317 ( .A(n142), .ZN(n222) );
  XNOR2_X1 U318 ( .A(n151), .B(n7), .ZN(SUM[12]) );
  NAND2_X1 U319 ( .A1(n147), .A2(n150), .ZN(n7) );
  OAI21_X1 U320 ( .B1(n183), .B2(n156), .A(n157), .ZN(n151) );
  XNOR2_X1 U321 ( .A(n162), .B(n8), .ZN(SUM[11]) );
  NAND2_X1 U322 ( .A1(n224), .A2(n161), .ZN(n8) );
  OAI21_X1 U323 ( .B1(n183), .B2(n163), .A(n164), .ZN(n162) );
  INV_X1 U324 ( .A(n160), .ZN(n224) );
  XNOR2_X1 U325 ( .A(n133), .B(n5), .ZN(SUM[14]) );
  NAND2_X1 U326 ( .A1(n130), .A2(n132), .ZN(n5) );
  OAI21_X1 U327 ( .B1(n183), .B2(n134), .A(n135), .ZN(n133) );
  OAI21_X1 U328 ( .B1(n142), .B2(n150), .A(n143), .ZN(n141) );
  AOI21_X1 U329 ( .B1(n155), .B2(n147), .A(n148), .ZN(n146) );
  INV_X1 U330 ( .A(n150), .ZN(n148) );
  INV_X1 U331 ( .A(n157), .ZN(n155) );
  NOR2_X1 U332 ( .A1(n149), .A2(n142), .ZN(n140) );
  NAND2_X1 U333 ( .A1(n140), .A2(n120), .ZN(n118) );
  INV_X1 U334 ( .A(n156), .ZN(n154) );
  AOI21_X1 U335 ( .B1(n127), .B2(n155), .A(n128), .ZN(n126) );
  OAI21_X1 U336 ( .B1(n139), .B2(n131), .A(n132), .ZN(n128) );
  INV_X1 U338 ( .A(n131), .ZN(n130) );
  NAND2_X1 U339 ( .A1(n108), .A2(n73), .ZN(n71) );
  NAND2_X1 U340 ( .A1(n73), .A2(n109), .ZN(n72) );
  NAND2_X1 U341 ( .A1(n176), .A2(n165), .ZN(n163) );
  INV_X1 U342 ( .A(n176), .ZN(n170) );
  INV_X1 U343 ( .A(n38), .ZN(n37) );
  INV_X1 U346 ( .A(n214), .ZN(n213) );
  XOR2_X1 U348 ( .A(n1), .B(n3), .Z(SUM[16]) );
  NAND2_X1 U349 ( .A1(n219), .A2(n114), .ZN(n3) );
  INV_X1 U350 ( .A(n113), .ZN(n219) );
  INV_X1 U351 ( .A(n108), .ZN(n106) );
  INV_X1 U355 ( .A(B[22]), .ZN(n63) );
  INV_X1 U357 ( .A(n149), .ZN(n147) );
  INV_X1 U359 ( .A(B[20]), .ZN(n81) );
  INV_X1 U362 ( .A(B[18]), .ZN(n98) );
  NOR2_X1 U363 ( .A1(n56), .A2(n39), .ZN(n38) );
  NAND2_X1 U364 ( .A1(B[24]), .A2(B[25]), .ZN(n39) );
  NOR2_X1 U365 ( .A1(n31), .A2(n26), .ZN(n25) );
  NAND2_X1 U366 ( .A1(B[22]), .A2(B[23]), .ZN(n56) );
  NOR2_X1 U368 ( .A1(n217), .A2(n215), .ZN(n214) );
  AOI21_X1 U369 ( .B1(n204), .B2(n195), .A(n196), .ZN(n194) );
  INV_X1 U370 ( .A(n205), .ZN(n204) );
  XNOR2_X1 U371 ( .A(n169), .B(n9), .ZN(SUM[10]) );
  NAND2_X1 U372 ( .A1(n165), .A2(n168), .ZN(n9) );
  OAI21_X1 U373 ( .B1(n183), .B2(n170), .A(n175), .ZN(n169) );
  XNOR2_X1 U374 ( .A(n124), .B(n4), .ZN(SUM[15]) );
  NAND2_X1 U375 ( .A1(n220), .A2(n123), .ZN(n4) );
  OAI21_X1 U376 ( .B1(n183), .B2(n125), .A(n126), .ZN(n124) );
  INV_X1 U377 ( .A(n122), .ZN(n220) );
  NOR2_X1 U378 ( .A1(n156), .A2(n118), .ZN(n116) );
  OAI21_X1 U379 ( .B1(n157), .B2(n118), .A(n119), .ZN(n117) );
  AOI21_X1 U380 ( .B1(n120), .B2(n141), .A(n121), .ZN(n119) );
  OAI21_X1 U381 ( .B1(n122), .B2(n132), .A(n123), .ZN(n121) );
  OAI21_X1 U382 ( .B1(n160), .B2(n168), .A(n161), .ZN(n159) );
  NAND2_X1 U383 ( .A1(A[13]), .A2(B[13]), .ZN(n143) );
  NOR2_X1 U384 ( .A1(n167), .A2(n160), .ZN(n158) );
  NAND2_X1 U385 ( .A1(n176), .A2(n158), .ZN(n156) );
  NOR2_X1 U386 ( .A1(n131), .A2(n122), .ZN(n120) );
  XNOR2_X1 U388 ( .A(n84), .B(n81), .ZN(SUM[20]) );
  OAI21_X1 U389 ( .B1(n1), .B2(n85), .A(n86), .ZN(n84) );
  INV_X1 U390 ( .A(n88), .ZN(n86) );
  INV_X1 U391 ( .A(n87), .ZN(n85) );
  XNOR2_X1 U392 ( .A(n112), .B(n2), .ZN(SUM[17]) );
  NAND2_X1 U393 ( .A1(n218), .A2(n111), .ZN(n2) );
  OAI21_X1 U394 ( .B1(n1), .B2(n113), .A(n114), .ZN(n112) );
  INV_X1 U395 ( .A(n110), .ZN(n218) );
  XNOR2_X1 U396 ( .A(n77), .B(n76), .ZN(SUM[21]) );
  OAI21_X1 U397 ( .B1(n1), .B2(n78), .A(n79), .ZN(n77) );
  NAND2_X1 U398 ( .A1(n88), .A2(B[20]), .ZN(n79) );
  NAND2_X1 U399 ( .A1(n87), .A2(B[20]), .ZN(n78) );
  NAND2_X1 U400 ( .A1(A[14]), .A2(B[14]), .ZN(n132) );
  OAI21_X1 U401 ( .B1(n1), .B2(n71), .A(n72), .ZN(n66) );
  XNOR2_X1 U404 ( .A(n101), .B(n98), .ZN(SUM[18]) );
  OAI21_X1 U405 ( .B1(n1), .B2(n106), .A(n103), .ZN(n101) );
  INV_X1 U406 ( .A(n109), .ZN(n103) );
  XNOR2_X1 U408 ( .A(n94), .B(n93), .ZN(SUM[19]) );
  OAI21_X1 U409 ( .B1(n1), .B2(n95), .A(n96), .ZN(n94) );
  NAND2_X1 U410 ( .A1(n109), .A2(B[18]), .ZN(n96) );
  NAND2_X1 U411 ( .A1(n108), .A2(B[18]), .ZN(n95) );
  XNOR2_X1 U412 ( .A(n59), .B(n58), .ZN(SUM[23]) );
  OAI21_X1 U413 ( .B1(n1), .B2(n60), .A(n61), .ZN(n59) );
  NAND2_X1 U414 ( .A1(n70), .A2(B[22]), .ZN(n61) );
  NAND2_X1 U415 ( .A1(n69), .A2(B[22]), .ZN(n60) );
  NAND2_X1 U416 ( .A1(B[20]), .A2(B[21]), .ZN(n74) );
  AOI21_X1 U418 ( .B1(n177), .B2(n165), .A(n166), .ZN(n164) );
  INV_X1 U419 ( .A(n168), .ZN(n166) );
  INV_X1 U421 ( .A(n177), .ZN(n175) );
  NAND2_X1 U422 ( .A1(B[18]), .A2(B[19]), .ZN(n91) );
  XNOR2_X1 U424 ( .A(n32), .B(n31), .ZN(SUM[26]) );
  OAI21_X1 U425 ( .B1(n1), .B2(n33), .A(n34), .ZN(n32) );
  INV_X1 U426 ( .A(n36), .ZN(n34) );
  INV_X1 U427 ( .A(n35), .ZN(n33) );
  XNOR2_X1 U428 ( .A(n49), .B(n48), .ZN(SUM[24]) );
  OAI21_X1 U429 ( .B1(n1), .B2(n50), .A(n51), .ZN(n49) );
  INV_X1 U430 ( .A(n53), .ZN(n51) );
  INV_X1 U431 ( .A(n52), .ZN(n50) );
  XNOR2_X1 U432 ( .A(n42), .B(n41), .ZN(SUM[25]) );
  OAI21_X1 U433 ( .B1(n1), .B2(n43), .A(n44), .ZN(n42) );
  NAND2_X1 U434 ( .A1(n53), .A2(B[24]), .ZN(n44) );
  NAND2_X1 U435 ( .A1(n52), .A2(B[24]), .ZN(n43) );
  NOR2_X1 U436 ( .A1(n113), .A2(n110), .ZN(n108) );
  OAI21_X1 U437 ( .B1(n110), .B2(n114), .A(n111), .ZN(n109) );
  AND2_X1 U438 ( .A1(n331), .A2(n217), .ZN(SUM[0]) );
  NAND2_X1 U439 ( .A1(A[12]), .A2(B[12]), .ZN(n150) );
  NAND2_X1 U440 ( .A1(A[16]), .A2(B[16]), .ZN(n114) );
  INV_X1 U441 ( .A(n167), .ZN(n165) );
  XOR2_X1 U442 ( .A(n217), .B(n215), .Z(SUM[1]) );
  OAI21_X1 U443 ( .B1(n1), .B2(n28), .A(n29), .ZN(n27) );
  NAND2_X1 U444 ( .A1(n36), .A2(B[26]), .ZN(n29) );
  NAND2_X1 U445 ( .A1(n35), .A2(B[26]), .ZN(n28) );
  INV_X1 U448 ( .A(B[25]), .ZN(n41) );
  NAND2_X1 U449 ( .A1(n226), .A2(n179), .ZN(n10) );
  INV_X1 U450 ( .A(n178), .ZN(n226) );
  NAND2_X1 U451 ( .A1(n195), .A2(n187), .ZN(n185) );
  AOI21_X1 U452 ( .B1(n187), .B2(n196), .A(n188), .ZN(n186) );
  NOR2_X1 U453 ( .A1(n192), .A2(n189), .ZN(n187) );
  AOI21_X1 U454 ( .B1(n206), .B2(n214), .A(n207), .ZN(n205) );
  OAI21_X1 U455 ( .B1(n208), .B2(n212), .A(n209), .ZN(n207) );
  NOR2_X1 U456 ( .A1(n211), .A2(n208), .ZN(n206) );
  XNOR2_X1 U457 ( .A(n191), .B(n12), .ZN(SUM[7]) );
  NAND2_X1 U458 ( .A1(n228), .A2(n190), .ZN(n12) );
  OAI21_X1 U459 ( .B1(n194), .B2(n192), .A(n193), .ZN(n191) );
  INV_X1 U460 ( .A(n189), .ZN(n228) );
  OAI21_X1 U461 ( .B1(n197), .B2(n203), .A(n198), .ZN(n196) );
  XOR2_X1 U462 ( .A(n183), .B(n11), .Z(SUM[8]) );
  NAND2_X1 U463 ( .A1(n227), .A2(n182), .ZN(n11) );
  INV_X1 U464 ( .A(n181), .ZN(n227) );
  NOR2_X1 U465 ( .A1(n202), .A2(n197), .ZN(n195) );
  NOR2_X1 U466 ( .A1(n342), .A2(B[3]), .ZN(n208) );
  INV_X1 U467 ( .A(B[23]), .ZN(n58) );
  XOR2_X1 U468 ( .A(n194), .B(n13), .Z(SUM[6]) );
  NAND2_X1 U469 ( .A1(n229), .A2(n193), .ZN(n13) );
  INV_X1 U470 ( .A(n192), .ZN(n229) );
  OAI21_X1 U471 ( .B1(n178), .B2(n182), .A(n179), .ZN(n177) );
  XOR2_X1 U472 ( .A(n199), .B(n14), .Z(SUM[5]) );
  NAND2_X1 U473 ( .A1(n230), .A2(n198), .ZN(n14) );
  AOI21_X1 U474 ( .B1(n204), .B2(n200), .A(n201), .ZN(n199) );
  INV_X1 U475 ( .A(n197), .ZN(n230) );
  NAND2_X1 U476 ( .A1(n342), .A2(B[3]), .ZN(n209) );
  OAI21_X1 U477 ( .B1(n189), .B2(n193), .A(n190), .ZN(n188) );
  INV_X1 U478 ( .A(B[24]), .ZN(n48) );
  NOR2_X1 U479 ( .A1(n181), .A2(n178), .ZN(n176) );
  NAND2_X1 U480 ( .A1(A[10]), .A2(B[10]), .ZN(n168) );
  XNOR2_X1 U481 ( .A(n204), .B(n15), .ZN(SUM[4]) );
  NAND2_X1 U482 ( .A1(n200), .A2(n203), .ZN(n15) );
  XOR2_X1 U483 ( .A(n17), .B(n213), .Z(SUM[2]) );
  NAND2_X1 U484 ( .A1(n233), .A2(n212), .ZN(n17) );
  INV_X1 U485 ( .A(n211), .ZN(n233) );
  XNOR2_X1 U486 ( .A(n210), .B(n16), .ZN(SUM[3]) );
  OAI21_X1 U487 ( .B1(n213), .B2(n211), .A(n212), .ZN(n210) );
  NAND2_X1 U488 ( .A1(n232), .A2(n209), .ZN(n16) );
  INV_X1 U489 ( .A(n208), .ZN(n232) );
  NAND2_X1 U490 ( .A1(A[15]), .A2(B[15]), .ZN(n123) );
  NAND2_X1 U491 ( .A1(A[17]), .A2(B[17]), .ZN(n111) );
  INV_X1 U492 ( .A(B[26]), .ZN(n31) );
  INV_X1 U493 ( .A(B[27]), .ZN(n26) );
  INV_X1 U494 ( .A(n202), .ZN(n200) );
  INV_X1 U495 ( .A(n203), .ZN(n201) );
  NAND2_X1 U496 ( .A1(n343), .A2(B[4]), .ZN(n203) );
  NAND2_X1 U497 ( .A1(n341), .A2(B[2]), .ZN(n212) );
  NAND2_X1 U498 ( .A1(n345), .A2(B[6]), .ZN(n193) );
  NAND2_X1 U499 ( .A1(n344), .A2(B[5]), .ZN(n198) );
  NAND2_X1 U500 ( .A1(n347), .A2(B[8]), .ZN(n182) );
  NAND2_X1 U501 ( .A1(n346), .A2(B[7]), .ZN(n190) );
  XNOR2_X1 U502 ( .A(n27), .B(n26), .ZN(SUM[27]) );
  NAND2_X1 U503 ( .A1(A[9]), .A2(B[9]), .ZN(n179) );
  NAND2_X1 U504 ( .A1(A[11]), .A2(B[11]), .ZN(n161) );
  XNOR2_X1 U505 ( .A(n180), .B(n10), .ZN(SUM[9]) );
  OAI21_X1 U506 ( .B1(n183), .B2(n181), .A(n182), .ZN(n180) );
  INV_X1 U507 ( .A(B[21]), .ZN(n76) );
  NAND2_X1 U508 ( .A1(B[0]), .A2(CI), .ZN(n217) );
  INV_X1 U509 ( .A(B[1]), .ZN(n215) );
  INV_X1 U510 ( .A(B[19]), .ZN(n93) );
  AOI21_X1 U511 ( .B1(n184), .B2(n116), .A(n117), .ZN(n115) );
  DFFR_X1 MY_CLK_r_REG198_S1 ( .D(A[8]), .CK(clk_i), .RN(rst_ni_INV), .Q(n347)
         );
  DFFR_X1 MY_CLK_r_REG200_S1 ( .D(A[7]), .CK(clk_i), .RN(rst_ni_INV), .Q(n346)
         );
  DFFR_X1 MY_CLK_r_REG202_S1 ( .D(A[6]), .CK(clk_i), .RN(rst_ni_INV), .Q(n345)
         );
  DFFR_X1 MY_CLK_r_REG204_S1 ( .D(A[5]), .CK(clk_i), .RN(rst_ni_INV), .Q(n344)
         );
  DFFR_X1 MY_CLK_r_REG207_S1 ( .D(A[4]), .CK(clk_i), .RN(rst_ni_INV), .Q(n343)
         );
  DFFR_X1 MY_CLK_r_REG210_S1 ( .D(A[3]), .CK(clk_i), .RN(rst_ni_INV), .Q(n342)
         );
  DFFR_X1 MY_CLK_r_REG213_S1 ( .D(A[2]), .CK(clk_i), .RN(rst_ni_INV), .Q(n341)
         );
  NOR2_X1 U267 ( .A1(A[13]), .A2(B[13]), .ZN(n142) );
  NOR2_X1 U268 ( .A1(n344), .A2(B[5]), .ZN(n197) );
  OAI21_X1 U274 ( .B1(n205), .B2(n185), .A(n186), .ZN(n184) );
  INV_X1 U275 ( .A(n184), .ZN(n183) );
  CLKBUF_X2 U285 ( .A(n115), .Z(n1) );
endmodule


module fpnew_top_DW01_sub_7 ( A, B, CI, DIFF, CO );
  input [27:0] A;
  input [27:0] B;
  output [27:0] DIFF;
  input CI;
  output CO;
  wire   n1, n2, n3, n4, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17,
         n18, n19, n20, n21, n22, n25, n26, n27, n28, n29, n31, n32, n33, n34,
         n35, n36, n37, n40, n41, n42, n44, n45, n46, n47, n48, n49, n50, n51,
         n52, n53, n54, n55, n56, n57, n58, n60, n61, n62, n63, n64, n65, n66,
         n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81,
         n82, n83, n84, n85, n86, n177, n179, n181;
  assign DIFF[0] = B[0];

  AND2_X1 U117 ( .A1(n10), .A2(n7), .ZN(n177) );
  OR2_X1 U119 ( .A1(B[20]), .A2(B[21]), .ZN(n179) );
  NOR2_X1 U121 ( .A1(n32), .A2(n16), .ZN(n181) );
  NAND2_X1 U123 ( .A1(n31), .A2(n25), .ZN(n22) );
  NAND2_X1 U127 ( .A1(n60), .A2(n52), .ZN(n51) );
  INV_X1 U128 ( .A(n53), .ZN(n52) );
  INV_X1 U130 ( .A(n54), .ZN(n53) );
  NOR2_X1 U131 ( .A1(n4), .A2(n1), .ZN(n3) );
  NAND2_X1 U132 ( .A1(n181), .A2(n177), .ZN(n4) );
  NOR2_X1 U133 ( .A1(B[12]), .A2(B[13]), .ZN(n54) );
  INV_X1 U134 ( .A(n181), .ZN(n15) );
  NAND2_X1 U135 ( .A1(n2), .A2(n10), .ZN(n9) );
  INV_X1 U136 ( .A(n32), .ZN(n31) );
  INV_X1 U138 ( .A(n41), .ZN(n40) );
  INV_X1 U139 ( .A(n61), .ZN(n60) );
  NAND2_X1 U140 ( .A1(n49), .A2(n60), .ZN(n48) );
  NAND2_X1 U141 ( .A1(n60), .A2(n57), .ZN(n56) );
  INV_X1 U143 ( .A(n86), .ZN(n85) );
  NOR2_X1 U145 ( .A1(n61), .A2(n45), .ZN(n44) );
  NAND2_X1 U146 ( .A1(n54), .A2(n46), .ZN(n45) );
  NAND2_X1 U147 ( .A1(n70), .A2(n62), .ZN(n61) );
  NOR2_X1 U148 ( .A1(B[20]), .A2(B[21]), .ZN(n25) );
  NOR2_X1 U149 ( .A1(n32), .A2(n16), .ZN(n2) );
  NAND2_X1 U150 ( .A1(n25), .A2(n17), .ZN(n16) );
  NOR2_X1 U151 ( .A1(B[22]), .A2(B[23]), .ZN(n17) );
  NOR2_X1 U152 ( .A1(B[17]), .A2(B[16]), .ZN(n41) );
  NAND2_X1 U153 ( .A1(n41), .A2(n33), .ZN(n32) );
  NOR2_X1 U154 ( .A1(B[18]), .A2(B[19]), .ZN(n33) );
  NAND2_X1 U155 ( .A1(n2), .A2(n13), .ZN(n12) );
  INV_X1 U156 ( .A(B[24]), .ZN(n13) );
  NAND2_X1 U157 ( .A1(n20), .A2(n31), .ZN(n19) );
  NOR2_X1 U158 ( .A1(n179), .A2(B[22]), .ZN(n20) );
  NAND2_X1 U159 ( .A1(n31), .A2(n28), .ZN(n27) );
  INV_X1 U160 ( .A(B[20]), .ZN(n28) );
  INV_X1 U161 ( .A(B[26]), .ZN(n7) );
  NOR2_X1 U162 ( .A1(B[24]), .A2(B[25]), .ZN(n10) );
  NOR2_X1 U163 ( .A1(B[1]), .A2(B[0]), .ZN(n86) );
  NAND2_X1 U164 ( .A1(n41), .A2(n36), .ZN(n35) );
  INV_X1 U165 ( .A(B[18]), .ZN(n36) );
  INV_X1 U166 ( .A(n73), .ZN(n72) );
  NAND2_X1 U167 ( .A1(n68), .A2(n65), .ZN(n64) );
  INV_X1 U168 ( .A(n69), .ZN(n68) );
  INV_X1 U169 ( .A(n70), .ZN(n69) );
  INV_X1 U170 ( .A(n82), .ZN(n81) );
  NAND2_X1 U171 ( .A1(n81), .A2(n78), .ZN(n77) );
  NOR2_X1 U172 ( .A1(B[8]), .A2(B[9]), .ZN(n70) );
  NAND2_X1 U174 ( .A1(n78), .A2(n75), .ZN(n74) );
  NOR2_X1 U175 ( .A1(B[6]), .A2(B[7]), .ZN(n75) );
  NOR2_X1 U176 ( .A1(B[4]), .A2(B[5]), .ZN(n78) );
  NAND2_X1 U177 ( .A1(n83), .A2(n86), .ZN(n82) );
  NOR2_X1 U178 ( .A1(B[2]), .A2(B[3]), .ZN(n83) );
  INV_X1 U179 ( .A(B[4]), .ZN(n80) );
  XNOR2_X1 U180 ( .A(B[9]), .B(n71), .ZN(DIFF[9]) );
  NOR2_X1 U181 ( .A1(n72), .A2(B[8]), .ZN(n71) );
  XOR2_X1 U182 ( .A(n85), .B(B[2]), .Z(DIFF[2]) );
  XOR2_X1 U183 ( .A(n1), .B(B[16]), .Z(DIFF[16]) );
  XOR2_X1 U184 ( .A(n72), .B(B[8]), .Z(DIFF[8]) );
  XOR2_X1 U185 ( .A(n77), .B(B[6]), .Z(DIFF[6]) );
  XNOR2_X1 U186 ( .A(n37), .B(B[18]), .ZN(DIFF[18]) );
  NOR2_X1 U187 ( .A1(n1), .A2(n40), .ZN(n37) );
  XNOR2_X1 U188 ( .A(n81), .B(B[4]), .ZN(DIFF[4]) );
  XNOR2_X1 U189 ( .A(n14), .B(B[24]), .ZN(DIFF[24]) );
  NOR2_X1 U190 ( .A1(n1), .A2(n15), .ZN(n14) );
  XOR2_X1 U191 ( .A(B[1]), .B(B[0]), .Z(DIFF[1]) );
  XOR2_X1 U192 ( .A(n79), .B(B[5]), .Z(DIFF[5]) );
  NAND2_X1 U193 ( .A1(n81), .A2(n80), .ZN(n79) );
  XNOR2_X1 U194 ( .A(n84), .B(B[3]), .ZN(DIFF[3]) );
  NOR2_X1 U195 ( .A1(n85), .A2(B[2]), .ZN(n84) );
  XNOR2_X1 U196 ( .A(B[7]), .B(n76), .ZN(DIFF[7]) );
  NOR2_X1 U197 ( .A1(n77), .A2(B[6]), .ZN(n76) );
  XNOR2_X1 U198 ( .A(n42), .B(B[17]), .ZN(DIFF[17]) );
  NOR2_X1 U199 ( .A1(n1), .A2(B[16]), .ZN(n42) );
  XNOR2_X1 U200 ( .A(n11), .B(B[25]), .ZN(DIFF[25]) );
  NOR2_X1 U201 ( .A1(n12), .A2(n1), .ZN(n11) );
  XNOR2_X1 U202 ( .A(n26), .B(B[21]), .ZN(DIFF[21]) );
  NOR2_X1 U203 ( .A1(n1), .A2(n27), .ZN(n26) );
  XNOR2_X1 U204 ( .A(n8), .B(B[26]), .ZN(DIFF[26]) );
  NOR2_X1 U205 ( .A1(n9), .A2(n1), .ZN(n8) );
  NOR2_X1 U206 ( .A1(n72), .A2(n61), .ZN(n58) );
  XNOR2_X1 U207 ( .A(n63), .B(B[11]), .ZN(DIFF[11]) );
  NOR2_X1 U208 ( .A1(n72), .A2(n64), .ZN(n63) );
  XNOR2_X1 U209 ( .A(n55), .B(B[13]), .ZN(DIFF[13]) );
  NOR2_X1 U210 ( .A1(n72), .A2(n56), .ZN(n55) );
  XNOR2_X1 U211 ( .A(n3), .B(B[27]), .ZN(DIFF[27]) );
  NOR2_X1 U212 ( .A1(n72), .A2(n51), .ZN(n50) );
  XNOR2_X1 U213 ( .A(n47), .B(B[15]), .ZN(DIFF[15]) );
  NOR2_X1 U214 ( .A1(n48), .A2(n72), .ZN(n47) );
  NOR2_X1 U215 ( .A1(n72), .A2(n69), .ZN(n66) );
  XNOR2_X1 U216 ( .A(n21), .B(B[22]), .ZN(DIFF[22]) );
  NOR2_X1 U217 ( .A1(n1), .A2(n22), .ZN(n21) );
  XNOR2_X1 U218 ( .A(n29), .B(B[20]), .ZN(DIFF[20]) );
  NOR2_X1 U219 ( .A1(n1), .A2(n32), .ZN(n29) );
  XNOR2_X1 U220 ( .A(n34), .B(B[19]), .ZN(DIFF[19]) );
  NOR2_X1 U221 ( .A1(n1), .A2(n35), .ZN(n34) );
  XNOR2_X1 U222 ( .A(n18), .B(B[23]), .ZN(DIFF[23]) );
  NOR2_X1 U223 ( .A1(n1), .A2(n19), .ZN(n18) );
  NOR2_X1 U224 ( .A1(B[14]), .A2(B[15]), .ZN(n46) );
  XNOR2_X1 U225 ( .A(n50), .B(B[14]), .ZN(DIFF[14]) );
  NOR2_X1 U226 ( .A1(n53), .A2(B[14]), .ZN(n49) );
  XNOR2_X1 U227 ( .A(n58), .B(B[12]), .ZN(DIFF[12]) );
  INV_X1 U228 ( .A(B[12]), .ZN(n57) );
  NOR2_X1 U229 ( .A1(B[10]), .A2(B[11]), .ZN(n62) );
  XNOR2_X1 U230 ( .A(n66), .B(B[10]), .ZN(DIFF[10]) );
  INV_X1 U231 ( .A(B[10]), .ZN(n65) );
  NOR2_X1 U118 ( .A1(n74), .A2(n82), .ZN(n73) );
  NAND2_X2 U120 ( .A1(n44), .A2(n73), .ZN(n1) );
endmodule


module fpnew_top_DW01_add_8 ( A, B, CI, SUM, CO );
  input [9:0] A;
  input [9:0] B;
  output [9:0] SUM;
  input CI;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n11, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n27, n28, n29, n30, n31, n32, n35, n36,
         n37, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51,
         n52, n53, n54, n55, n57, n58, n59, n60, n61, n62, n63, n101, n102;

  INV_X1 U76 ( .A(n55), .ZN(n101) );
  NOR2_X1 U77 ( .A1(B[1]), .A2(A[1]), .ZN(n49) );
  INV_X1 U78 ( .A(n52), .ZN(n51) );
  INV_X1 U79 ( .A(n43), .ZN(n42) );
  XOR2_X1 U80 ( .A(n51), .B(n7), .Z(SUM[1]) );
  NAND2_X1 U81 ( .A1(n62), .A2(n50), .ZN(n7) );
  INV_X1 U82 ( .A(n49), .ZN(n62) );
  OAI21_X1 U83 ( .B1(n53), .B2(n55), .A(n54), .ZN(n52) );
  XNOR2_X1 U84 ( .A(n48), .B(n6), .ZN(SUM[2]) );
  NAND2_X1 U85 ( .A1(n61), .A2(n47), .ZN(n6) );
  OAI21_X1 U86 ( .B1(n51), .B2(n49), .A(n50), .ZN(n48) );
  INV_X1 U87 ( .A(n46), .ZN(n61) );
  AOI21_X1 U88 ( .B1(n44), .B2(n52), .A(n45), .ZN(n43) );
  NOR2_X1 U89 ( .A1(n49), .A2(n46), .ZN(n44) );
  OAI21_X1 U90 ( .B1(n46), .B2(n50), .A(n47), .ZN(n45) );
  XOR2_X1 U91 ( .A(n37), .B(n4), .Z(SUM[4]) );
  NAND2_X1 U92 ( .A1(n59), .A2(n36), .ZN(n4) );
  AOI21_X1 U93 ( .B1(n42), .B2(n60), .A(n39), .ZN(n37) );
  INV_X1 U94 ( .A(n35), .ZN(n59) );
  NAND2_X1 U95 ( .A1(n63), .A2(n54), .ZN(n8) );
  INV_X1 U96 ( .A(n53), .ZN(n63) );
  XNOR2_X1 U97 ( .A(n42), .B(n5), .ZN(SUM[3]) );
  NAND2_X1 U98 ( .A1(n60), .A2(n41), .ZN(n5) );
  XOR2_X1 U99 ( .A(n28), .B(n3), .Z(SUM[5]) );
  NAND2_X1 U100 ( .A1(n58), .A2(n27), .ZN(n3) );
  AOI21_X1 U101 ( .B1(n42), .B2(n29), .A(n30), .ZN(n28) );
  INV_X1 U102 ( .A(n24), .ZN(n58) );
  XOR2_X1 U103 ( .A(n21), .B(n2), .Z(SUM[6]) );
  NAND2_X1 U104 ( .A1(n57), .A2(n20), .ZN(n2) );
  AOI21_X1 U105 ( .B1(n22), .B2(n42), .A(n23), .ZN(n21) );
  INV_X1 U106 ( .A(n19), .ZN(n57) );
  INV_X1 U107 ( .A(n40), .ZN(n60) );
  NOR2_X1 U108 ( .A1(n40), .A2(n35), .ZN(n29) );
  NOR2_X1 U109 ( .A1(n31), .A2(n24), .ZN(n22) );
  INV_X1 U110 ( .A(n29), .ZN(n31) );
  OAI21_X1 U111 ( .B1(n35), .B2(n41), .A(n36), .ZN(n30) );
  OAI21_X1 U112 ( .B1(n32), .B2(n24), .A(n27), .ZN(n23) );
  INV_X1 U113 ( .A(n30), .ZN(n32) );
  INV_X1 U114 ( .A(n41), .ZN(n39) );
  OAI21_X1 U115 ( .B1(n43), .B2(n15), .A(n16), .ZN(n14) );
  AOI21_X1 U116 ( .B1(n17), .B2(n30), .A(n18), .ZN(n16) );
  NAND2_X1 U117 ( .A1(n29), .A2(n17), .ZN(n15) );
  OAI21_X1 U118 ( .B1(n19), .B2(n27), .A(n20), .ZN(n18) );
  XNOR2_X1 U119 ( .A(n14), .B(n1), .ZN(SUM[7]) );
  NAND2_X1 U120 ( .A1(n102), .A2(n13), .ZN(n1) );
  NOR2_X1 U121 ( .A1(n24), .A2(n19), .ZN(n17) );
  INV_X1 U122 ( .A(n9), .ZN(SUM[8]) );
  AOI21_X1 U123 ( .B1(n14), .B2(n102), .A(n11), .ZN(n9) );
  INV_X1 U124 ( .A(n13), .ZN(n11) );
  NOR2_X1 U125 ( .A1(B[0]), .A2(A[0]), .ZN(n53) );
  NAND2_X1 U126 ( .A1(B[0]), .A2(A[0]), .ZN(n54) );
  NAND2_X1 U127 ( .A1(B[1]), .A2(A[1]), .ZN(n50) );
  NOR2_X1 U128 ( .A1(B[2]), .A2(A[2]), .ZN(n46) );
  NOR2_X1 U129 ( .A1(B[3]), .A2(A[3]), .ZN(n40) );
  NOR2_X1 U130 ( .A1(B[4]), .A2(A[4]), .ZN(n35) );
  NAND2_X1 U131 ( .A1(B[3]), .A2(A[3]), .ZN(n41) );
  NAND2_X1 U132 ( .A1(B[4]), .A2(A[4]), .ZN(n36) );
  NOR2_X1 U133 ( .A1(B[5]), .A2(A[5]), .ZN(n24) );
  NAND2_X1 U134 ( .A1(B[5]), .A2(A[5]), .ZN(n27) );
  NOR2_X1 U135 ( .A1(B[6]), .A2(A[6]), .ZN(n19) );
  OR2_X1 U136 ( .A1(B[7]), .A2(A[7]), .ZN(n102) );
  NAND2_X1 U137 ( .A1(B[6]), .A2(A[6]), .ZN(n20) );
  NAND2_X1 U138 ( .A1(B[2]), .A2(A[2]), .ZN(n47) );
  NAND2_X1 U139 ( .A1(B[7]), .A2(A[7]), .ZN(n13) );
  XNOR2_X1 U140 ( .A(n8), .B(n101), .ZN(SUM[0]) );
  INV_X1 U141 ( .A(CI), .ZN(n55) );
endmodule


module fpnew_top_DW01_inc_3 ( A, SUM );
  input [9:0] A;
  output [9:0] SUM;
  wire   n1, n2, n3, n4, n5, n6, n9, n10, n12, n13, n14, n15, n18, n19, n22,
         n23, n24, n25, n27, n28, n30, n31, n32, n34;

  NOR2_X1 U48 ( .A1(n25), .A2(n32), .ZN(n24) );
  INV_X1 U49 ( .A(n24), .ZN(n23) );
  NOR2_X1 U50 ( .A1(n23), .A2(n14), .ZN(n13) );
  NOR2_X1 U51 ( .A1(n23), .A2(n22), .ZN(n19) );
  INV_X1 U52 ( .A(n32), .ZN(n31) );
  NOR2_X1 U53 ( .A1(n4), .A2(n3), .ZN(n2) );
  XNOR2_X1 U54 ( .A(n13), .B(n12), .ZN(SUM[6]) );
  XOR2_X1 U55 ( .A(n23), .B(n22), .Z(SUM[4]) );
  XNOR2_X1 U56 ( .A(n31), .B(n30), .ZN(SUM[2]) );
  XOR2_X1 U57 ( .A(n4), .B(n3), .Z(SUM[8]) );
  INV_X1 U58 ( .A(A[0]), .ZN(SUM[0]) );
  NAND2_X1 U59 ( .A1(A[3]), .A2(A[2]), .ZN(n25) );
  NAND2_X1 U60 ( .A1(A[1]), .A2(A[0]), .ZN(n32) );
  NOR2_X1 U61 ( .A1(n23), .A2(n10), .ZN(n9) );
  NAND2_X1 U62 ( .A1(n15), .A2(A[6]), .ZN(n10) );
  INV_X1 U63 ( .A(n14), .ZN(n15) );
  NAND2_X1 U64 ( .A1(A[5]), .A2(A[4]), .ZN(n14) );
  NAND2_X1 U65 ( .A1(n31), .A2(A[2]), .ZN(n28) );
  NAND2_X1 U66 ( .A1(n5), .A2(n24), .ZN(n4) );
  NOR2_X1 U67 ( .A1(n14), .A2(n6), .ZN(n5) );
  NAND2_X1 U68 ( .A1(A[6]), .A2(A[7]), .ZN(n6) );
  INV_X1 U69 ( .A(A[4]), .ZN(n22) );
  INV_X1 U70 ( .A(A[6]), .ZN(n12) );
  INV_X1 U71 ( .A(A[2]), .ZN(n30) );
  INV_X1 U72 ( .A(A[3]), .ZN(n27) );
  INV_X1 U73 ( .A(A[5]), .ZN(n18) );
  INV_X1 U74 ( .A(A[1]), .ZN(n34) );
  INV_X1 U75 ( .A(A[8]), .ZN(n3) );
  INV_X1 U76 ( .A(A[9]), .ZN(n1) );
  XNOR2_X1 U77 ( .A(n2), .B(n1), .ZN(SUM[9]) );
  XOR2_X1 U78 ( .A(n9), .B(A[7]), .Z(SUM[7]) );
  XNOR2_X1 U79 ( .A(n34), .B(A[0]), .ZN(SUM[1]) );
  XNOR2_X1 U80 ( .A(n19), .B(n18), .ZN(SUM[5]) );
  XOR2_X1 U81 ( .A(n28), .B(n27), .Z(SUM[3]) );
endmodule


module fpnew_top ( clk_i, rst_ni, operands_i, rnd_mode_i, op_i, op_mod_i, 
        src_fmt_i, dst_fmt_i, int_fmt_i, vectorial_op_i, tag_i, in_valid_i, 
        in_ready_o, flush_i, result_o, tag_o, out_valid_o, out_ready_i, busy_o, 
        status_o_NV_, status_o_DZ_, status_o_OF_, status_o_UF_, status_o_NX_
 );
  input [47:0] operands_i;
  input [2:0] rnd_mode_i;
  input [3:0] op_i;
  input [2:0] src_fmt_i;
  input [2:0] dst_fmt_i;
  input [1:0] int_fmt_i;
  output [15:0] result_o;
  input clk_i, rst_ni, op_mod_i, vectorial_op_i, tag_i, in_valid_i, flush_i,
         out_ready_i;
  output in_ready_o, tag_o, out_valid_o, busy_o, status_o_NV_, status_o_DZ_,
         status_o_OF_, status_o_UF_, status_o_NX_;
  wire   N31, N32, opgrp_in_ready_0_, N119,
         gen_operation_groups_0__i_opgroup_block_fmt_out_valid_4_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N342,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N341,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N340,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N339,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N338,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N337,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N336,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N335,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N334,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N333,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N309,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N308,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N307,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N306,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N305,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N304,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N303,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N302,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N301,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N300,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N299,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__1_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__2_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__3_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__4_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__5_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__6_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__7_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__8_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__9_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N246,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N245,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N244,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N243,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N242,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N241,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N240,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N239,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N238,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N237,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N236,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N235,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N234,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N233,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N232,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N231,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N230,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N229,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N228,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N227,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N226,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N225,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N224,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N223,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N222,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N221,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N220,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N219,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_inject_carry_in,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N154,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_info_b_is_subnormal_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_info_b_is_normal_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_info_a_is_normal_,
         n556, n574, n584, n624, n712, n713, n714, n716, n717, n718, n719,
         n720, n721, n722, n723, n724, n725, n726, n727, n728, n729, n730,
         n731,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N298,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N295,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N294,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N291,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N290,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N289,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_9_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_8_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_7_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_6_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_5_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_4_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_3_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_2_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_1_,
         gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_549_A_0_,
         add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_0_,
         add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_1_,
         add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_2_,
         add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_3_,
         add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_4_,
         add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_5_,
         add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_6_,
         add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_7_,
         add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_8_,
         n832, n833, n838, n841, n842, n843, n845, n846, n847, n848, n849,
         n850, n852, n853, n854, n855, n856, n857, n858, n859, n860, n861,
         n862, n863, n864, n865, n866, n868, n869, n870, n871, n872, n873,
         n874, n875, n876, n877, n878, n879, n880, n881, n882, n883, n884,
         n885, n886, n887, n888, n889, n891, n893, n894, n895, n897, n898,
         n899, n900, n901, n902, n903, n904, n905, n906, n908, n909, n912,
         n916, n917, n918, n919, n920, n922, n923, n925, n926, n929, n930,
         n931, n933, n934, n936, n937, n938, n939, n940, n941, n943, n944,
         n945, n946, n947, n948, n949, n950, n951, n952, n953, n954, n955,
         n958, n959, n960, n962, n963, n964, n965, n967, n968, n969, n970,
         n971, n972, n973, n974, n975, n977, n978, n979, n980, n981, n982,
         n983, n984, n985, n986, n989, n990, n991, n992, n993, n994, n995,
         n996, n997, n999, n1000, n1001, n1002, n1003, n1004, n1005, n1006,
         n1008, n1009, n1010, n1011, n1012, n1013, n1015, n1016, n1017, n1018,
         n1019, n1020, n1022, n1023, n1025, n1026, n1027, n1028, n1029, n1030,
         n1031, n1032, n1035, n1036, n1037, n1038, n1039, n1040, n1041, n1042,
         n1043, n1045, n1048, n1049, n1050, n1051, n1052, n1053, n1054, n1055,
         n1056, n1057, n1059, n1060, n1062, n1063, n1064, n1065, n1066, n1067,
         n1069, n1070, n1071, n1072, n1073, n1074, n1076, n1077, n1078, n1079,
         n1080, n1081, n1082, n1083, n1084, n1085, n1086, n1087, n1088, n1089,
         n1090, n1091, n1092, n1093, n1094, n1095, n1096, n1097, n1098, n1099,
         n1100, n1101, n1102, n1103, n1104, n1105, n1106, n1107, n1108, n1109,
         n1110, n1111, n1112, n1113, n1114, n1115, n1116, n1117, n1118, n1120,
         n1121, n1122, n1123, n1124, n1125, n1126, n1127, n1128, n1129, n1130,
         n1131, n1132, n1133, n1134, n1135, n1136, n1137, n1138, n1139, n1141,
         n1143, n1144, n1145, n1146, n1148, n1149, n1150, n1152, n1155, n1156,
         n1158, n1159, n1161, n1162, n1163, n1164, n1165, n1166, n1167, n1168,
         n1169, n1172, n1176, n1178, n1179, n1180, n1181, n1183, n1184, n1186,
         n1192, n1193, n1194, n1213, n1214, n1215, n1216, n1218, n1220, n1221,
         n1225, n1226, n1227, n1228, n1229, n1230, n1231, n1232, n1233, n1234,
         n1235, n1236, n1237, n1238, n1239, n1240, n1241, n1242, n1243, n1244,
         n1245, n1246, n1248, n1249, n1250, n1251, n1253, n1254, n1255, n1256,
         n1258, n1259, n1260, n1261, n1262, n1263, n1264, n1265, n1266, n1267,
         n1268, n1269, n1270, n1271, n1272, n1273, n1274, n1275, n1276, n1277,
         n1278, n1279, n1280, n1281, n1282, n1283, n1284, n1285, n1286, n1287,
         n1288, n1289, n1290, n1291, n1292, n1293, n1294, n1295, n1296, n1297,
         n1298, n1299, n1300, n1301, n1302, n1303, n1304, n1305, n1306, n1307,
         n1308, n1309, n1310, n1311, n1312, n1313, n1316, n1317, n1318, n1319,
         n1320, n1321, n1322, n1323, n1324, n1327, n1328, n1329, n1330, n1332,
         n1333, n1334, n1335, n1336, n1337, n1338, n1339, n1340, n1341, n1342,
         n1343, n1344, n1345, n1346, n1347, n1348, n1349, n1350, n1351, n1352,
         n1353, n1354, n1357, n1358, n1359, n1360, n1361, n1362, n1363, n1364,
         n1365, n1366, n1367, n1368, n1369, n1370, n1371, n1372, n1373, n1374,
         n1375, n1376, n1377, n1378, n1379, n1380, n1381, n1382, n1383, n1384,
         n1385, n1386, n1387, n1388, n1389, n1390, n1391, n1392, n1393, n1394,
         n1395, n1396, n1397, n1398, n1399, n1400, n1401, n1402, n1403, n1404,
         n1405, n1406, n1407, n1408, n1409, n1410, n1411, n1412, n1413, n1414,
         n1415, n1416, n1417, n1418, n1419, n1420, n1421, n1422, n1423, n1424,
         n1425, n1426, n1427, n1428, n1429, n1430, n1431, n1432, n1433, n1434,
         n1435, n1436, n1437, n1438, n1439, n1440, n1441, n1442, n1443, n1444,
         n1445, n1447, n1448, n1449, n1450, n1451, n1452, n1453, n1454, n1455,
         n1456, n1457, n1458, n1459, n1460, n1461, n1462, n1463, n1464, n1465,
         n1466, n1467, n1468, n1469, n1470, n1471, n1472, n1473, n1474, n1475,
         n1476, n1477, n1478, n1479, n1480, n1481, n1482, n1483, n1484, n1485,
         n1486, n1487, n1488, n1489, n1490, n1491, n1493, n1494, n1495, n1496,
         n1497, n1498, n1499, n1500, n1501, n1502, n1503, n1504, n1505, n1506,
         n1507, n1508, n1509, n1510, n1511, n1512, n1513, n1514, n1515, n1519,
         n1520, n1522, n1523, n1524, n1526, n1530, n1533, n1534, n1535, n1536,
         n1537, n1538, n1539, n1540, n1541, n1542, n1543, n1544, n1546, n1547,
         n1549, n1550, n1551, n1552, n1553, n1554, n1555, n1556, n1557, n1558,
         n1559, n1560, n1561, n1562, n1563, n1564, n1565, n1567, n1568, n1569,
         n1571, n1572, n1573, n1574, n1575, n1576, n1577, n1578, n1579, n1580,
         n1581, n1582, n1583, n1584, n1585, n1586, n1587, n1588, n1589, n1590,
         n1591, n1592, n1593, n1595, n1596, n1597, n1598, n1599, n1600, n1601,
         n1602, n1603, n1604, n1605, n1606, n1607, n1608, n1609, n1610, n1612,
         n1613, n1614, n1615, n1616, n1617, n1618, n1619, n1620, n1621, n1622,
         n1623, n1624, n1625, n1626, n1628, n1629, n1630, n1631, n1632, n1633,
         n1634, n1635, n1636, n1637, n1638, n1639, n1640, n1641, n1642, n1643,
         n1644, n1645, n1646, n1647, n1648, n1649, n1650, n1651, n1652, n1653,
         n1654, n1655, n1656, n1657, n1658, n1659, n1660, n1661, n1662, n1663,
         n1664, n1665, n1666, n1667, n1668, n1669, n1670, n1671, n1672, n1673,
         n1674, n1675, n1676, n1677, n1678, n1679, n1680, n1681, n1682, n1683,
         n1684, n1685, n1686, n1688, n1689, n1690, n1691, n1692, n1693, n1694,
         n1695, n1696, n1697, n1698, n1699, n1700, n1701, n1702, n1703, n1704,
         n1705, n1706, n1707, n1708, n1709, n1710, n1711, n1712, n1713, n1714,
         n1715, n1717, n1718, n1719, n1720, n1721, n1722, n1723, n1724, n1725,
         n1726, n1727, n1728, n1729, n1730, n1731, n1732, n1733, n1734, n1735,
         n1736, n1737, n1738, n1739, n1740, n1741, n1742, n1743, n1744, n1745,
         n1746, n1747, n1748, n1749, n1750, n1751, n1752, n1753, n1754, n1755,
         n1756, n1758, n1759, n1760, n1761, n1762, n1763, n1764, n1765, n1766,
         n1767, n1768, n1769, n1770, n1771, n1772, n1773, n1774, n1775, n1776,
         n1777, n1778, n1779, n1780, n1781, n1782, n1783, n1784, n1785, n1786,
         n1787, n1788, n1789, n1790, n1791, n1792, n1793, n1794, n1795, n1796,
         n1797, n1798, n1799, n1800, n1801, n1802, n1803, n1804, n1805, n1806,
         n1807, n1808, n1809, n1810, n1811, n1812, n1813, n1814, n1815, n1816,
         n1817, n1818, n1819, n1820, n1821, n1822, n1823, n1824, n1825, n1826,
         n1827, n1828, n1829, n1830, n1831, n1832, n1833, n1834, n1835, n1836,
         n1837, n1838, n1839, n1840, n1841, n1842, n1843, n1844, n1845, n1846,
         n1847, n1848, n1850, n1851, n1853, n1854, n1855, n1856, n1857, n1858,
         n1859, n1860, n1861, n1862, n1863, n1864, n1865, n1866, n1867, n1868,
         n1869, n1870, n1871, n1872, n1873, n1874, n1875, n1876, n1877, n1878,
         n1879, n1880, n1881, n1882, n1883, n1884, n1885, n1886, n1887, n1888,
         n1889, n1890, n1891, n1892, n1893, n1894, n1895, n1896, n1897, n1898,
         n1899, n1900, n1901, n1902, n1903, n1904, n1905, n1906, n1907, n1908,
         n1909, n1910, n1911, n1912, n1913, n1914, n1915, n1916, n1917, n1918,
         n1919, n1920, n1921, n1922, n1923, n1924, n1925, n1926, n1927, n1928,
         n1929, n1930, n1931, n1932, n1933, n1934, n1935, n1936, n1937, n1938,
         n1939, n1940, n1941, n1943, n1945, n1947, n1953, n1955, n1957, n1958,
         n1959, n1960, n1961, n1962, n1963, n1966, n1967, n1968, n1969, n1970,
         n1971, n1972, n1973, n1974, n1975, n1976, n1978, n1979, n1980, n1981,
         n1982, n1983, n1984, n1985, n1986, n1987, n1988, n1989, n1990, n1992,
         n1993, n1994, n1996, n1997, n1998, n1999, n2000, n2001, n2002, n2003,
         n2004, n2006, n2007, n2008, n2009, n2010, n2011, n2012, n2013, n2021,
         n2022, n2023, n2024, n2025, n2026, n2027, n2028, n2029, n2030, n2031,
         n2032, n2033, n2034, n2035, n2036, n2037, n2038, n2039, n2050, n2051,
         n2052, n2053, n2054, n2055, n2056, n2057, n2058, n2059, n2060, n2061,
         n2062, n2063, n2064, n2065, n2066, n2067, n2068, n2069, n2070, n2071,
         n2072, n2073, n2074, n2075, n2076, n2077, n2078, n2079, n2080, n2081,
         n2082, n2083, n2097, n2099, n2101, n2103, n2105, n2107, n2109, n2111,
         n2113, n2115, n2117, n2118, n2119, n2120, n2121, n2122, n2123, n2124,
         n2125, n2126, n2127, n2128, n2129, n2130, n2131, n2364, n2365, n2366,
         n2367, n2368, n2369, n2370, n2371, n2372, n2373, n2374, n2375, n2376,
         n2377, n2378, n2379, n2380, n2381, n2382, n2383, n2384, n2385, n2386,
         n2387, n2388, n2389, n2390, n2391, n2392, n2393, n2394, n2395, n2396,
         n2397, n2398, n2399, n2400, n2401, n2402, n2403, n2404, n2405, n2406,
         n2407, n2408, n2409, n2410, n2411, n2412, n2413, n2414, n2415, n2416,
         n2417, n2418, n2419, n2420, n2421, n2422, n2423, n2424, n2425, n2426,
         n2427, n2428, n2429, n2430, n2431, n2432, n2433, n2434, n2435, n2436,
         n2437, n2438, n2439, n2440, n2441, n2442, n2443, n2444, n2445, n2446,
         n2447, n2448, n2449, n2450, n2451, n2452, n2453, n2454, n2455, n2456,
         n2457, n2458, n2459, n2460, n2461, n2462, n2463, n2464, n2465, n2466,
         n2467, n2468, n2469, n2470, n2471, n2472, n2473, n2474, n2475, n2476,
         n2477, n2478, n2479, n2480, n2481, n2482, n2483, n2484, n2485, n2486,
         n2487, n2488, n2489, n2490, n2491, n2492, n2493, n2494, n2495, n2496,
         n2497, n2498, n2499, n2500, n2501, n2503, n2504, n2505, n2506, n2507,
         n2508, n2509, n2510, n2511, n2512, n2513, n2514, n2515, n2516, n2517,
         n2518, n2519, n2520, n2521, n2522, n2523, n2524, n2525, n2526, n2527,
         n2528, n2529, n2530, n2531, n2532, n2533, n2534, n2535, n2536, n2537,
         n2538, n2539, n2540, n2541, n2542, n2543, n2544, n2545, n2546, n2547,
         n2548, n2549, n2550, n2551, n2552, n2553, n2554, n2555, n2556, n2557,
         n2558, n2559, n2560, n2561, n2562, n2563, n2564, n2565, n2566, n2567,
         n2568, n2569, n2570, n2571, n2572, n2573, n2574, n2575, n2576, n2577,
         n2578, n2579, n2580, n2581, n2582, n2583, n2584, n2585, n2586, n2587,
         n2588, n2589, n2590, n2591, n2595, n2596, n2597, n2599, n2600, n2601,
         n2602, n2603, n2604, n2605, n2606, n2607, n2608, n2609, n2610, n2611,
         n2612, n2613, n2614, n2615, n2616, n2617, n2618, n2619, n2620, n2621,
         n2622, n2623, n2624, n2625, n2626, n2627, n2628, n2629, n2630, n2631,
         n2632, n2633, n2634, n2635, n2636, n2637, n2638, n2639, n2640, n2641,
         n2642, n2643, n2644, n2645, n2646, n2647, n2648, n2649, n2650, n2651,
         n2652, n2653, n2654, n2655, n2656, n2657, n2658, n2659, n2660, n2661,
         n2662, n2663, n2664, n2665, n2666, n2667, n2668, n2669, n2670, n2671,
         n2672, n2673, n2674, n2675, n2676, n2677, n2678, n2679, n2680, n2681,
         n2682, n2683, n2684, n2685, n2686, n2687, n2688, n2689, n2690, n2691,
         n2692, n2693, n2694, n2695, n2696, n2697, n2698, n2699, n2700,
         SYNOPSYS_UNCONNECTED_1;
  wire  
         [28:0] gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw
;
  wire  
         [27:0] gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted
;
  wire  
         [15:0] gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_product
;
  wire  
         [9:0] gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference
;
  wire  
         [9:0] gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_addend
;
  wire  
         [14:0] gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a
;
  assign status_o_DZ_ = 1'b0;

  CLKBUF_X1 U729 ( .A(n1006), .Z(n838) );
  NAND2_X1 U730 ( .A1(n1004), .A2(n832), .ZN(n1089) );
  AND2_X1 U731 ( .A1(n1032), .A2(n950), .ZN(n832) );
  AND3_X1 U732 ( .A1(n1922), .A2(n1969), .A3(n1970), .ZN(n1012) );
  INV_X1 U733 ( .A(n850), .ZN(n833) );
  OAI221_X1 U736 ( .B1(n965), .B2(n1868), .C1(n1861), .C2(n1750), .A(n1676), 
        .ZN(n1818) );
  BUF_X2 U742 ( .A(n1882), .Z(n841) );
  NAND4_X1 U743 ( .A1(n1979), .A2(n1982), .A3(n1980), .A4(n1981), .ZN(n842) );
  INV_X1 U745 ( .A(n1791), .ZN(n843) );
  XNOR2_X1 U746 ( .A(n1006), .B(n1901), .ZN(n1914) );
  INV_X1 U747 ( .A(n1073), .ZN(n845) );
  BUF_X1 U748 ( .A(n1791), .Z(n1073) );
  AND2_X1 U751 ( .A1(n1738), .A2(n1708), .ZN(n847) );
  AND3_X2 U753 ( .A1(n1020), .A2(n1641), .A3(n1640), .ZN(n906) );
  XNOR2_X1 U754 ( .A(n848), .B(n1900), .ZN(n1917) );
  NAND2_X1 U755 ( .A1(n980), .A2(n1005), .ZN(n848) );
  CLKBUF_X1 U756 ( .A(n979), .Z(n849) );
  AND2_X1 U757 ( .A1(n854), .A2(n1789), .ZN(n850) );
  NAND2_X1 U760 ( .A1(n1789), .A2(n1788), .ZN(n852) );
  AND2_X1 U761 ( .A1(n996), .A2(n995), .ZN(n853) );
  AND2_X1 U762 ( .A1(n1018), .A2(n1069), .ZN(n925) );
  OAI221_X1 U765 ( .B1(n1787), .B2(n1152), .C1(n842), .C2(n1785), .A(n1784), 
        .ZN(n854) );
  BUF_X2 U766 ( .A(n901), .Z(n1152) );
  AND2_X1 U769 ( .A1(n1779), .A2(n1790), .ZN(n1025) );
  AND2_X1 U770 ( .A1(n1110), .A2(n1763), .ZN(n963) );
  INV_X1 U771 ( .A(n948), .ZN(n1480) );
  OAI221_X1 U772 ( .B1(n2656), .B2(n1184), .C1(n2567), .C2(n1139), .A(n1804), 
        .ZN(n1820) );
  INV_X1 U773 ( .A(n925), .ZN(n1750) );
  INV_X1 U774 ( .A(n1025), .ZN(n1776) );
  INV_X1 U775 ( .A(n963), .ZN(n1773) );
  INV_X1 U776 ( .A(n1288), .ZN(n1313) );
  INV_X1 U777 ( .A(n898), .ZN(n1945) );
  AND3_X1 U779 ( .A1(n727), .A2(n724), .A3(n716), .ZN(n868) );
  OR2_X1 U780 ( .A1(n1111), .A2(n1765), .ZN(n869) );
  AND3_X1 U781 ( .A1(n1466), .A2(n725), .A3(n724), .ZN(n870) );
  OR2_X1 U782 ( .A1(n1673), .A2(n1700), .ZN(n871) );
  OR2_X1 U783 ( .A1(n1821), .A2(n1745), .ZN(n872) );
  OR2_X1 U784 ( .A1(n1692), .A2(n990), .ZN(n874) );
  AND2_X1 U785 ( .A1(n1465), .A2(n955), .ZN(n1159) );
  XNOR2_X1 U786 ( .A(n885), .B(n886), .ZN(n1918) );
  NAND3_X1 U787 ( .A1(n1900), .A2(n1156), .A3(n1005), .ZN(n885) );
  NAND2_X1 U788 ( .A1(n931), .A2(n833), .ZN(n886) );
  NAND2_X1 U789 ( .A1(n1581), .A2(n2520), .ZN(n887) );
  OAI22_X1 U790 ( .A1(n1369), .A2(n2542), .B1(n1357), .B2(n2561), .ZN(n888) );
  AND4_X1 U791 ( .A1(n889), .A2(n1220), .A3(n891), .A4(n1218), .ZN(n1236) );
  OAI22_X1 U792 ( .A1(n1280), .A2(n1311), .B1(n1308), .B2(n1280), .ZN(n893) );
  AND4_X1 U793 ( .A1(n894), .A2(n895), .A3(n1221), .A4(n897), .ZN(n1235) );
  XNOR2_X1 U794 ( .A(n899), .B(n1085), .ZN(n898) );
  NAND2_X1 U795 ( .A1(n1055), .A2(n964), .ZN(n899) );
  INV_X1 U796 ( .A(n849), .ZN(n900) );
  NAND3_X1 U797 ( .A1(n1664), .A2(n906), .A3(n1677), .ZN(n901) );
  AND4_X1 U798 ( .A1(n902), .A2(n903), .A3(n904), .A4(n905), .ZN(n1215) );
  AND4_X1 U799 ( .A1(n1376), .A2(n1353), .A3(n1398), .A4(n1348), .ZN(n1428) );
  AND3_X1 U800 ( .A1(n1642), .A2(n1641), .A3(n1640), .ZN(n1065) );
  CLKBUF_X1 U802 ( .A(n1906), .Z(n908) );
  XOR2_X1 U803 ( .A(n1908), .B(n1903), .Z(n909) );
  CLKBUF_X1 U806 ( .A(n1863), .Z(n912) );
  NAND3_X1 U809 ( .A1(n898), .A2(n1918), .A3(n1917), .ZN(n1910) );
  NOR4_X1 U810 ( .A1(n1070), .A2(n1941), .A3(n1934), .A4(n982), .ZN(n1155) );
  OAI21_X1 U811 ( .B1(n2700), .B2(n1117), .A(n1486), .ZN(n1503) );
  AOI22_X1 U812 ( .A1(n1088), .A2(n2396), .B1(n1109), .B2(n2398), .ZN(n1657)
         );
  AOI22_X1 U813 ( .A1(n1120), .A2(n1846), .B1(n1848), .B2(n1847), .ZN(n1851)
         );
  AOI22_X1 U816 ( .A1(n1621), .A2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N299), .B1(n1574), .B2(n2364), .ZN(n1790) );
  INV_X1 U817 ( .A(n945), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N290) );
  OAI21_X1 U818 ( .B1(n2700), .B2(n1117), .A(n1486), .ZN(n916) );
  AND2_X1 U819 ( .A1(n1891), .A2(n833), .ZN(n917) );
  CLKBUF_X1 U821 ( .A(n1109), .Z(n1148) );
  INV_X1 U822 ( .A(n965), .ZN(n918) );
  INV_X1 U823 ( .A(n1671), .ZN(n919) );
  INV_X1 U824 ( .A(n1860), .ZN(n920) );
  INV_X1 U825 ( .A(n1071), .ZN(n1860) );
  CLKBUF_X1 U827 ( .A(n1088), .Z(n922) );
  AND2_X1 U828 ( .A1(n1709), .A2(n1801), .ZN(n923) );
  CLKBUF_X1 U830 ( .A(n1774), .Z(n930) );
  CLKBUF_X1 U831 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[9]), .Z(n926) );
  CLKBUF_X1 U832 ( .A(n1994), .Z(status_o_NX_) );
  INV_X1 U834 ( .A(n1043), .ZN(n929) );
  INV_X1 U835 ( .A(n1979), .ZN(n931) );
  INV_X1 U837 ( .A(n919), .ZN(n933) );
  XNOR2_X1 U838 ( .A(n838), .B(n1905), .ZN(n934) );
  CLKBUF_X1 U840 ( .A(n1916), .Z(n936) );
  CLKBUF_X1 U841 ( .A(n1920), .Z(n937) );
  INV_X1 U842 ( .A(n1080), .ZN(n938) );
  CLKBUF_X1 U844 ( .A(n1982), .Z(n940) );
  NOR4_X1 U848 ( .A1(n1050), .A2(n1894), .A3(n1974), .A4(n1941), .ZN(n943) );
  AND2_X1 U849 ( .A1(n1497), .A2(n1496), .ZN(n944) );
  XNOR2_X1 U850 ( .A(n946), .B(n962), .ZN(n945) );
  XOR2_X1 U851 ( .A(n1048), .B(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__1_), .Z(n946) );
  AND2_X1 U852 ( .A1(n1078), .A2(n1079), .ZN(n947) );
  INV_X1 U854 ( .A(n962), .ZN(n949) );
  NAND2_X2 U856 ( .A1(n1695), .A2(n1699), .ZN(n1027) );
  AND2_X1 U857 ( .A1(n1902), .A2(n1903), .ZN(n950) );
  AND2_X1 U858 ( .A1(n1482), .A2(n1483), .ZN(n951) );
  AND2_X1 U859 ( .A1(n1482), .A2(n1483), .ZN(n975) );
  INV_X1 U860 ( .A(n1087), .ZN(n1083) );
  BUF_X1 U861 ( .A(n1607), .Z(n952) );
  INV_X1 U862 ( .A(n1607), .ZN(n953) );
  NOR2_X1 U863 ( .A1(n1059), .A2(n1468), .ZN(n978) );
  BUF_X1 U864 ( .A(n1928), .Z(n954) );
  AND3_X1 U865 ( .A1(n1121), .A2(n1467), .A3(n719), .ZN(n955) );
  AND2_X1 U868 ( .A1(n1017), .A2(n958), .ZN(n981) );
  AND2_X1 U869 ( .A1(n1901), .A2(n1902), .ZN(n958) );
  NAND2_X1 U870 ( .A1(n1489), .A2(n853), .ZN(n1491) );
  NAND2_X1 U871 ( .A1(n1159), .A2(n959), .ZN(n1485) );
  AND2_X1 U872 ( .A1(n993), .A2(n960), .ZN(n959) );
  INV_X1 U873 ( .A(n1037), .ZN(n960) );
  NOR3_X1 U875 ( .A1(n1464), .A2(n1474), .A3(n871), .ZN(n1465) );
  AND3_X1 U877 ( .A1(n1078), .A2(n1079), .A3(n1473), .ZN(n1063) );
  BUF_X1 U878 ( .A(n1893), .Z(n1009) );
  AOI221_X1 U879 ( .B1(n920), .B2(n938), .C1(n1685), .C2(n923), .A(n1632), 
        .ZN(n1633) );
  NOR2_X1 U881 ( .A1(n1941), .A2(n1041), .ZN(n964) );
  INV_X1 U885 ( .A(n978), .ZN(n1612) );
  AND2_X1 U886 ( .A1(n1159), .A2(n993), .ZN(n967) );
  OR2_X1 U888 ( .A1(n977), .A2(n1037), .ZN(n968) );
  INV_X1 U889 ( .A(n1036), .ZN(n1481) );
  AND2_X1 U890 ( .A1(n1468), .A2(n948), .ZN(n1036) );
  INV_X1 U892 ( .A(n1712), .ZN(n970) );
  OR2_X1 U893 ( .A1(n2549), .A2(n1150), .ZN(n971) );
  OR2_X1 U894 ( .A1(n2573), .A2(n1139), .ZN(n972) );
  NAND3_X1 U895 ( .A1(n971), .A2(n972), .A3(n1681), .ZN(n1712) );
  BUF_X2 U896 ( .A(n1808), .Z(n1139) );
  NOR2_X1 U897 ( .A1(n989), .A2(n874), .ZN(n1755) );
  OAI21_X1 U898 ( .B1(n1677), .B2(n841), .A(n1073), .ZN(n973) );
  OAI21_X1 U899 ( .B1(n1677), .B2(n1882), .A(n1073), .ZN(n974) );
  NAND2_X1 U901 ( .A1(n1159), .A2(n993), .ZN(n977) );
  OAI21_X1 U902 ( .B1(n1163), .B2(n2628), .A(n1084), .ZN(n1996) );
  INV_X1 U903 ( .A(n1721), .ZN(n979) );
  AND2_X1 U904 ( .A1(n1895), .A2(n1904), .ZN(n980) );
  BUF_X2 U905 ( .A(n1088), .Z(n1183) );
  CLKBUF_X1 U906 ( .A(n1730), .Z(n1011) );
  NAND4_X1 U907 ( .A1(n1967), .A2(n1978), .A3(n833), .A4(n1928), .ZN(n982) );
  CLKBUF_X1 U908 ( .A(n1967), .Z(n1054) );
  INV_X1 U909 ( .A(n1898), .ZN(n983) );
  OR2_X1 U910 ( .A1(n1479), .A2(n1478), .ZN(n985) );
  NAND2_X1 U911 ( .A1(n985), .A2(n978), .ZN(n1484) );
  AND2_X1 U912 ( .A1(n986), .A2(n853), .ZN(n1520) );
  OAI21_X1 U913 ( .B1(n1057), .B2(n1488), .A(n1487), .ZN(n986) );
  OAI221_X1 U914 ( .B1(n2567), .B2(n1184), .C1(n2577), .C2(n1022), .A(n1667), 
        .ZN(n1668) );
  OR2_X2 U916 ( .A1(n1740), .A2(n1864), .ZN(n1870) );
  AND2_X1 U918 ( .A1(n1694), .A2(n1693), .ZN(n989) );
  AND2_X1 U919 ( .A1(n1114), .A2(n1704), .ZN(n990) );
  NAND3_X1 U920 ( .A1(n1484), .A2(n968), .A3(n951), .ZN(n991) );
  NAND3_X1 U921 ( .A1(n951), .A2(n968), .A3(n1484), .ZN(n992) );
  OR2_X1 U922 ( .A1(n1471), .A2(n1697), .ZN(n993) );
  INV_X1 U923 ( .A(n1023), .ZN(n994) );
  OR2_X1 U924 ( .A1(n1060), .A2(n878), .ZN(n995) );
  OR2_X1 U925 ( .A1(n1496), .A2(n1490), .ZN(n996) );
  NOR4_X1 U926 ( .A1(n982), .A2(n1050), .A3(n1941), .A4(n1974), .ZN(n997) );
  OAI221_X1 U928 ( .B1(n2631), .B2(n1624), .C1(n1625), .C2(n2580), .A(n1602), 
        .ZN(n999) );
  NAND3_X1 U929 ( .A1(n1484), .A2(n1485), .A3(n975), .ZN(n1601) );
  INV_X1 U930 ( .A(n1869), .ZN(n1000) );
  INV_X1 U931 ( .A(n843), .ZN(n1001) );
  OR2_X1 U932 ( .A1(n2572), .A2(n1027), .ZN(n1002) );
  OR2_X1 U933 ( .A1(n2578), .A2(n1139), .ZN(n1003) );
  AND2_X1 U934 ( .A1(n1904), .A2(n997), .ZN(n1004) );
  AND2_X1 U935 ( .A1(n1897), .A2(n1012), .ZN(n1005) );
  NAND2_X1 U936 ( .A1(n980), .A2(n1012), .ZN(n1006) );
  INV_X1 U938 ( .A(n1725), .ZN(n1008) );
  OAI21_X1 U939 ( .B1(n1775), .B2(n1064), .A(n930), .ZN(n1010) );
  BUF_X2 U940 ( .A(n1882), .Z(n1013) );
  AND3_X1 U941 ( .A1(n1922), .A2(n1969), .A3(n1970), .ZN(n1017) );
  INV_X1 U943 ( .A(n1012), .ZN(n1929) );
  OR2_X1 U944 ( .A1(n2575), .A2(n1027), .ZN(n1015) );
  OR2_X1 U945 ( .A1(n2658), .A2(n1139), .ZN(n1016) );
  NAND3_X1 U946 ( .A1(n1655), .A2(n1016), .A3(n1015), .ZN(n1658) );
  NOR2_X1 U947 ( .A1(n1726), .A2(n1725), .ZN(n1018) );
  INV_X1 U948 ( .A(n1018), .ZN(n1056) );
  INV_X1 U949 ( .A(n900), .ZN(n1019) );
  OR2_X1 U952 ( .A1(n1688), .A2(n1056), .ZN(n1733) );
  CLKBUF_X1 U953 ( .A(n1636), .Z(n1023) );
  OR2_X1 U954 ( .A1(n2590), .A2(n1619), .ZN(n1623) );
  INV_X1 U956 ( .A(n1077), .ZN(n1026) );
  INV_X1 U957 ( .A(n1791), .ZN(n1783) );
  NAND2_X1 U958 ( .A1(n1695), .A2(n1699), .ZN(n1809) );
  BUF_X1 U960 ( .A(n1109), .Z(n1149) );
  INV_X1 U961 ( .A(n1745), .ZN(n1028) );
  XNOR2_X1 U962 ( .A(n908), .B(n917), .ZN(n1029) );
  OR2_X1 U963 ( .A1(n2566), .A2(n1027), .ZN(n1030) );
  OR2_X1 U964 ( .A1(n2570), .A2(n1138), .ZN(n1031) );
  NAND2_X1 U966 ( .A1(n980), .A2(n1032), .ZN(n1906) );
  AND2_X1 U967 ( .A1(n1017), .A2(n1901), .ZN(n1032) );
  NAND2_X1 U970 ( .A1(n1696), .A2(n714), .ZN(n1037) );
  NAND2_X1 U971 ( .A1(n1463), .A2(n868), .ZN(n1464) );
  NAND2_X1 U972 ( .A1(n925), .A2(n1638), .ZN(n1038) );
  NAND2_X1 U973 ( .A1(n1863), .A2(n1071), .ZN(n1039) );
  INV_X1 U974 ( .A(n1637), .ZN(n1040) );
  AND3_X1 U975 ( .A1(n1040), .A2(n1039), .A3(n1038), .ZN(n1642) );
  NAND2_X1 U976 ( .A1(n1054), .A2(n1968), .ZN(n1041) );
  NAND2_X1 U977 ( .A1(n1055), .A2(n1042), .ZN(n1940) );
  INV_X1 U978 ( .A(n1041), .ZN(n1042) );
  NOR3_X1 U979 ( .A1(n1747), .A2(n1746), .A3(n872), .ZN(n1749) );
  INV_X1 U980 ( .A(n841), .ZN(n1043) );
  NAND2_X1 U982 ( .A1(n854), .A2(n1789), .ZN(n1045) );
  NAND2_X1 U984 ( .A1(n992), .A2(n1603), .ZN(n1048) );
  NAND2_X1 U985 ( .A1(n991), .A2(n1603), .ZN(n1049) );
  AND2_X1 U986 ( .A1(n1533), .A2(n2407), .ZN(n1164) );
  AND3_X1 U987 ( .A1(n1009), .A2(n954), .A3(n1017), .ZN(n1055) );
  INV_X1 U988 ( .A(n1968), .ZN(n1050) );
  INV_X1 U989 ( .A(n1055), .ZN(n1933) );
  AND3_X1 U990 ( .A1(n1052), .A2(n1051), .A3(n1053), .ZN(n1659) );
  NAND2_X1 U991 ( .A1(n923), .A2(n1857), .ZN(n1051) );
  NAND2_X1 U992 ( .A1(n925), .A2(n1658), .ZN(n1052) );
  NAND2_X1 U993 ( .A1(n1071), .A2(n1855), .ZN(n1053) );
  NOR2_X1 U994 ( .A1(n901), .A2(n869), .ZN(n1766) );
  AND2_X1 U995 ( .A1(n1503), .A2(n1067), .ZN(n1057) );
  AND2_X1 U997 ( .A1(n1158), .A2(n955), .ZN(n1059) );
  INV_X1 U998 ( .A(n977), .ZN(n1060) );
  CLKBUF_X1 U1000 ( .A(n1664), .Z(n1062) );
  INV_X1 U1001 ( .A(n1819), .ZN(n1064) );
  NAND2_X1 U1002 ( .A1(n1600), .A2(n1624), .ZN(n1066) );
  NAND2_X1 U1003 ( .A1(n948), .A2(n870), .ZN(n1468) );
  NAND2_X1 U1005 ( .A1(n1600), .A2(n1624), .ZN(n1625) );
  OR2_X1 U1006 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__2_), .A2(n1607), .ZN(n1067) );
  NAND2_X1 U1007 ( .A1(n1503), .A2(n1067), .ZN(n1497) );
  INV_X1 U1009 ( .A(n1009), .ZN(n1070) );
  XNOR2_X1 U1010 ( .A(n1908), .B(n1903), .ZN(n1919) );
  AND2_X2 U1011 ( .A1(n1708), .A2(n1069), .ZN(n1071) );
  AND2_X1 U1012 ( .A1(n1104), .A2(n1103), .ZN(n1072) );
  AND2_X1 U1013 ( .A1(n1994), .A2(n1072), .ZN(status_o_UF_) );
  OR2_X1 U1014 ( .A1(n1913), .A2(n1992), .ZN(n1074) );
  NAND2_X1 U1015 ( .A1(n1920), .A2(n1074), .ZN(n1994) );
  INV_X1 U1016 ( .A(n1062), .ZN(n1076) );
  OAI221_X1 U1017 ( .B1(n2632), .B2(n1624), .C1(n1625), .C2(n2423), .A(n1604), 
        .ZN(n1077) );
  OR2_X1 U1018 ( .A1(n1475), .A2(n1481), .ZN(n1078) );
  OR2_X1 U1019 ( .A1(n948), .A2(n1474), .ZN(n1079) );
  BUF_X1 U1020 ( .A(n1871), .Z(n1080) );
  OR2_X1 U1021 ( .A1(n1494), .A2(n2421), .ZN(n1081) );
  NOR2_X1 U1023 ( .A1(n1494), .A2(n2421), .ZN(n1163) );
  OR2_X1 U1024 ( .A1(n1491), .A2(n1082), .ZN(n1530) );
  NAND2_X1 U1025 ( .A1(n1523), .A2(n1083), .ZN(n1082) );
  OR2_X1 U1026 ( .A1(n1491), .A2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__5_), .ZN(n1086) );
  OR2_X1 U1027 ( .A1(n2530), .A2(n2529), .ZN(n1084) );
  AND2_X1 U1029 ( .A1(n1898), .A2(n1978), .ZN(n1085) );
  OR2_X1 U1030 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__7_), .A2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__6_), .ZN(n1087) );
  AND2_X2 U1031 ( .A1(n1671), .A2(n1026), .ZN(n1088) );
  XNOR2_X1 U1034 ( .A(n1089), .B(n1108), .ZN(n1096) );
  XOR2_X1 U1037 ( .A(n1090), .B(n1124), .Z(n1564) );
  NAND2_X1 U1038 ( .A1(n2056), .A2(n1363), .ZN(n1090) );
  INV_X1 U1046 ( .A(n1597), .ZN(n1593) );
  AND2_X1 U1047 ( .A1(n1441), .A2(n1577), .ZN(n1091) );
  AND2_X1 U1048 ( .A1(n1091), .A2(n1575), .ZN(n1092) );
  AND2_X1 U1049 ( .A1(n1384), .A2(n1575), .ZN(n1093) );
  INV_X1 U1050 ( .A(n1186), .ZN(n1184) );
  AND2_X1 U1051 ( .A1(n1410), .A2(n1579), .ZN(n1094) );
  AND2_X1 U1052 ( .A1(n2618), .A2(n2647), .ZN(n1095) );
  AND2_X1 U1053 ( .A1(n1341), .A2(n1380), .ZN(n1097) );
  AND2_X1 U1054 ( .A1(n1410), .A2(n1367), .ZN(n1098) );
  NAND2_X1 U1055 ( .A1(n1362), .A2(n1345), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[24]) );
  NAND2_X1 U1056 ( .A1(n1392), .A2(n1391), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[12]) );
  XOR2_X1 U1057 ( .A(n1443), .B(n1420), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[1]) );
  XNOR2_X1 U1058 ( .A(n1904), .B(n1099), .ZN(n1916) );
  NAND2_X1 U1059 ( .A1(n1155), .A2(n1012), .ZN(n1099) );
  AND2_X1 U1060 ( .A1(n1334), .A2(n1380), .ZN(n1100) );
  AND3_X1 U1061 ( .A1(n2586), .A2(n1338), .A3(n1336), .ZN(n1101) );
  NAND2_X1 U1062 ( .A1(n1392), .A2(n1383), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[16]) );
  OR2_X1 U1067 ( .A1(n1102), .A2(n926), .ZN(n1543) );
  AND4_X1 U1068 ( .A1(n2649), .A2(n2645), .A3(n1095), .A4(n1515), .ZN(n1102)
         );
  BUF_X1 U1072 ( .A(n1251), .Z(n1169) );
  AND4_X1 U1078 ( .A1(n934), .A2(n1029), .A3(n1945), .A4(n1947), .ZN(n1103) );
  AND4_X1 U1079 ( .A1(n1953), .A2(n1955), .A3(n909), .A4(n1096), .ZN(n1104) );
  AND2_X1 U1080 ( .A1(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_2_), .A2(n1306), .ZN(n1105) );
  AND2_X1 U1081 ( .A1(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_3_), .A2(n1105), .ZN(n1106) );
  AND2_X1 U1082 ( .A1(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_4_), .A2(n1106), .ZN(n1107) );
  AND2_X1 U1084 ( .A1(n1892), .A2(n833), .ZN(n1108) );
  XNOR2_X1 U1089 ( .A(n1309), .B(n1308), .ZN(n1310) );
  AND2_X2 U1090 ( .A1(n1165), .A2(n1077), .ZN(n1109) );
  AND2_X1 U1091 ( .A1(n963), .A2(n1764), .ZN(n1111) );
  AND2_X1 U1092 ( .A1(n1293), .A2(n1333), .ZN(n1113) );
  XNOR2_X1 U1093 ( .A(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_0_), .B(n1311), .ZN(n1312) );
  AND2_X1 U1094 ( .A1(n1018), .A2(n1864), .ZN(n1114) );
  XNOR2_X1 U1095 ( .A(n1054), .B(n1935), .ZN(n1936) );
  XNOR2_X1 U1096 ( .A(n1969), .B(n1925), .ZN(n1926) );
  MUX2_X1 U1097 ( .A(n1597), .B(n1598), .S(n1958), .Z(n1599) );
  AND2_X1 U1098 ( .A1(n1616), .A2(n2544), .ZN(n1115) );
  AND3_X1 U1099 ( .A1(n1129), .A2(n1242), .A3(n1241), .ZN(n1116) );
  OAI221_X1 U1112 ( .B1(n2548), .B2(n1809), .C1(n2550), .C2(n1139), .A(n1646), 
        .ZN(n1720) );
  XOR2_X1 U1114 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__2_), .B(n1117), .Z(n1609) );
  NOR2_X1 U1115 ( .A1(n2623), .A2(n887), .ZN(n1118) );
  OAI222_X1 U1116 ( .A1(n2575), .A2(n1146), .B1(n2657), .B2(n1139), .C1(n2655), 
        .C2(n1145), .ZN(n1638) );
  AND2_X1 U1118 ( .A1(n1754), .A2(n1755), .ZN(n1120) );
  AND2_X1 U1119 ( .A1(n720), .A2(n721), .ZN(n1121) );
  XNOR2_X1 U1120 ( .A(n1501), .B(n1500), .ZN(n1122) );
  XNOR2_X1 U1121 ( .A(n944), .B(n1502), .ZN(n1123) );
  AND2_X1 U1122 ( .A1(n1113), .A2(n2055), .ZN(n1124) );
  AND2_X1 U1123 ( .A1(n2021), .A2(n1363), .ZN(n1125) );
  XNOR2_X1 U1124 ( .A(n1126), .B(n1127), .ZN(n1558) );
  AND2_X1 U1125 ( .A1(n2050), .A2(n1363), .ZN(n1126) );
  AND2_X1 U1126 ( .A1(n1128), .A2(n2057), .ZN(n1127) );
  AND2_X1 U1127 ( .A1(n1124), .A2(n2056), .ZN(n1128) );
  AND2_X1 U1128 ( .A1(n2074), .A2(n1275), .ZN(n1129) );
  XNOR2_X1 U1129 ( .A(n1130), .B(n1131), .ZN(n1552) );
  AND2_X1 U1130 ( .A1(n2052), .A2(n1363), .ZN(n1130) );
  AND2_X1 U1131 ( .A1(n1132), .A2(n2051), .ZN(n1131) );
  AND2_X1 U1132 ( .A1(n1127), .A2(n2050), .ZN(n1132) );
  XNOR2_X1 U1133 ( .A(n1133), .B(n1134), .ZN(n1549) );
  AND2_X1 U1134 ( .A1(n2053), .A2(n1363), .ZN(n1133) );
  AND2_X1 U1135 ( .A1(n1131), .A2(n2052), .ZN(n1134) );
  XNOR2_X1 U1136 ( .A(n1941), .B(n1940), .ZN(n1943) );
  NAND2_X1 U1139 ( .A1(n1214), .A2(n2503), .ZN(n1999) );
  NAND3_X1 U1140 ( .A1(opgrp_in_ready_0_), .A2(n2010), .A3(n1213), .ZN(n2000)
         );
  NAND2_X1 U1141 ( .A1(out_valid_o), .A2(n2610), .ZN(n1992) );
  NAND2_X1 U1142 ( .A1(n2452), .A2(out_valid_o), .ZN(n1998) );
  AND2_X1 U1143 ( .A1(n1137), .A2(n1259), .ZN(n1261) );
  CLKBUF_X1 U1146 ( .A(n1109), .Z(n1143) );
  INV_X1 U1147 ( .A(n1109), .ZN(n1144) );
  INV_X1 U1148 ( .A(n1143), .ZN(n1145) );
  INV_X1 U1149 ( .A(n1088), .ZN(n1146) );
  BUF_X1 U1151 ( .A(n1143), .Z(n1181) );
  INV_X1 U1153 ( .A(n1186), .ZN(n1150) );
  INV_X1 U1154 ( .A(n1809), .ZN(n1186) );
  NAND3_X1 U1155 ( .A1(n1664), .A2(n906), .A3(n1677), .ZN(n1886) );
  NAND2_X1 U1156 ( .A1(n1788), .A2(n1789), .ZN(n1898) );
  NAND3_X1 U1157 ( .A1(n1020), .A2(n1641), .A3(n1640), .ZN(n1882) );
  AND2_X1 U1158 ( .A1(n1904), .A2(n943), .ZN(n1156) );
  NOR4_X1 U1160 ( .A1(n1464), .A2(n1474), .A3(n1700), .A4(n1673), .ZN(n1158)
         );
  INV_X1 U1162 ( .A(n999), .ZN(n1165) );
  NAND2_X1 U1163 ( .A1(n2501), .A2(n1624), .ZN(n1166) );
  OAI222_X4 U1164 ( .A1(n2527), .A2(n1066), .B1(n2504), .B2(n1619), .C1(n2596), 
        .C2(n1624), .ZN(n1726) );
  OAI222_X4 U1165 ( .A1(n2388), .A2(n1619), .B1(n1618), .B2(n1066), .C1(n2660), 
        .C2(n1624), .ZN(n1725) );
  OAI211_X2 U1168 ( .C1(n1540), .C2(n1541), .A(n2629), .B(n1539), .ZN(n1624)
         );
  OAI221_X4 U1169 ( .B1(n1626), .B2(n1066), .C1(n2661), .C2(n1624), .A(n1623), 
        .ZN(n1864) );
  INV_X1 U1170 ( .A(opgrp_in_ready_0_), .ZN(n1997) );
  INV_X1 U1172 ( .A(dst_fmt_i[1]), .ZN(n1213) );
  INV_X1 U1173 ( .A(n2000), .ZN(n1251) );
  NOR2_X1 U1174 ( .A1(n2003), .A2(n1251), .ZN(n584) );
  OR2_X1 U1175 ( .A1(out_ready_i), .A2(n2640), .ZN(n1214) );
  INV_X1 U1176 ( .A(n1214), .ZN(n2004) );
  INV_X1 U1177 ( .A(n1999), .ZN(n1961) );
  NOR2_X1 U1178 ( .A1(n2004), .A2(n1961), .ZN(n574) );
  NAND2_X1 U1179 ( .A1(n2576), .A2(n2000), .ZN(n2058) );
  MUX2_X1 U1180 ( .A(n2500), .B(operands_i[0]), .S(n1168), .Z(n2062) );
  MUX2_X1 U1181 ( .A(n2499), .B(operands_i[1]), .S(n1168), .Z(n2063) );
  MUX2_X1 U1182 ( .A(n2498), .B(operands_i[2]), .S(n1168), .Z(n2064) );
  MUX2_X1 U1183 ( .A(n2497), .B(operands_i[3]), .S(n1168), .Z(n2059) );
  MUX2_X1 U1184 ( .A(n2496), .B(operands_i[4]), .S(n1168), .Z(n2061) );
  MUX2_X1 U1185 ( .A(n2495), .B(operands_i[5]), .S(n1172), .Z(n2060) );
  MUX2_X1 U1186 ( .A(n2494), .B(operands_i[6]), .S(n1168), .Z(n2065) );
  MUX2_X1 U1187 ( .A(n2493), .B(operands_i[16]), .S(n1172), .Z(n2131) );
  MUX2_X1 U1188 ( .A(n2492), .B(operands_i[17]), .S(n1172), .Z(n2130) );
  MUX2_X1 U1189 ( .A(n2491), .B(operands_i[18]), .S(n1172), .Z(n2129) );
  MUX2_X1 U1190 ( .A(n2490), .B(operands_i[19]), .S(n1172), .Z(n2128) );
  MUX2_X1 U1191 ( .A(n2489), .B(operands_i[20]), .S(n1168), .Z(n2127) );
  MUX2_X1 U1192 ( .A(n2488), .B(operands_i[21]), .S(n1172), .Z(n2126) );
  MUX2_X1 U1193 ( .A(n2487), .B(operands_i[22]), .S(n1172), .Z(n2125) );
  NAND2_X1 U1194 ( .A1(n2543), .A2(n2000), .ZN(n2074) );
  MUX2_X1 U1195 ( .A(n2486), .B(op_i[1]), .S(n1172), .Z(n2078) );
  MUX2_X1 U1196 ( .A(n2485), .B(op_i[0]), .S(n1172), .Z(n2082) );
  MUX2_X1 U1197 ( .A(n2484), .B(operands_i[14]), .S(n1172), .Z(n2070) );
  MUX2_X1 U1198 ( .A(n2483), .B(operands_i[13]), .S(n1172), .Z(n2071) );
  MUX2_X1 U1199 ( .A(n2482), .B(operands_i[12]), .S(n1172), .Z(n2072) );
  MUX2_X1 U1200 ( .A(n2481), .B(operands_i[11]), .S(n1172), .Z(n2073) );
  MUX2_X1 U1201 ( .A(n2480), .B(operands_i[10]), .S(n1172), .Z(n2066) );
  MUX2_X1 U1202 ( .A(n2479), .B(operands_i[9]), .S(n1172), .Z(n2067) );
  MUX2_X1 U1203 ( .A(n2478), .B(operands_i[8]), .S(n1172), .Z(n2068) );
  MUX2_X1 U1204 ( .A(n2477), .B(operands_i[7]), .S(n1172), .Z(n2069) );
  MUX2_X1 U1205 ( .A(n2476), .B(operands_i[30]), .S(n1169), .Z(n2117) );
  MUX2_X1 U1206 ( .A(n2475), .B(operands_i[29]), .S(n1169), .Z(n2118) );
  MUX2_X1 U1207 ( .A(n2474), .B(operands_i[28]), .S(n1169), .Z(n2119) );
  MUX2_X1 U1208 ( .A(n2473), .B(operands_i[27]), .S(n1169), .Z(n2120) );
  MUX2_X1 U1209 ( .A(n2472), .B(operands_i[26]), .S(n1169), .Z(n2121) );
  MUX2_X1 U1210 ( .A(n2471), .B(operands_i[25]), .S(n1169), .Z(n2122) );
  MUX2_X1 U1211 ( .A(n2470), .B(operands_i[24]), .S(n1169), .Z(n2123) );
  MUX2_X1 U1212 ( .A(n2469), .B(operands_i[23]), .S(n1169), .Z(n2124) );
  NAND2_X1 U1213 ( .A1(n2545), .A2(n2000), .ZN(n2021) );
  MUX2_X1 U1214 ( .A(n2468), .B(operands_i[46]), .S(n1169), .Z(n2053) );
  MUX2_X1 U1215 ( .A(n2467), .B(operands_i[45]), .S(n1169), .Z(n2052) );
  MUX2_X1 U1216 ( .A(n2466), .B(operands_i[44]), .S(n1169), .Z(n2051) );
  MUX2_X1 U1217 ( .A(n2465), .B(operands_i[43]), .S(n1169), .Z(n2050) );
  MUX2_X1 U1218 ( .A(n2464), .B(operands_i[42]), .S(n1168), .Z(n2057) );
  MUX2_X1 U1219 ( .A(n2463), .B(operands_i[41]), .S(n1168), .Z(n2056) );
  MUX2_X1 U1220 ( .A(n2462), .B(operands_i[40]), .S(n1168), .Z(n2055) );
  MUX2_X1 U1221 ( .A(n2461), .B(operands_i[39]), .S(n1168), .Z(n2054) );
  MUX2_X1 U1222 ( .A(n2460), .B(operands_i[38]), .S(n1168), .Z(n2033) );
  MUX2_X1 U1223 ( .A(n2459), .B(operands_i[37]), .S(n1168), .Z(n2034) );
  MUX2_X1 U1224 ( .A(n2458), .B(operands_i[36]), .S(n1168), .Z(n2035) );
  MUX2_X1 U1225 ( .A(n2457), .B(operands_i[35]), .S(n1168), .Z(n2036) );
  MUX2_X1 U1226 ( .A(n2456), .B(operands_i[34]), .S(n1168), .Z(n2037) );
  MUX2_X1 U1227 ( .A(n2455), .B(operands_i[33]), .S(n1168), .Z(n2038) );
  MUX2_X1 U1228 ( .A(n2454), .B(operands_i[32]), .S(n1168), .Z(n2039) );
  NAND4_X1 U1229 ( .A1(n1216), .A2(n873), .A3(n861), .A4(n1215), .ZN(n1240) );
  INV_X1 U1230 ( .A(n1240), .ZN(n1284) );
  INV_X1 U1231 ( .A(n2119), .ZN(n1220) );
  INV_X1 U1233 ( .A(n2117), .ZN(n1218) );
  NOR4_X1 U1235 ( .A1(n1220), .A2(n889), .A3(n1218), .A4(n891), .ZN(n1226) );
  INV_X1 U1239 ( .A(n2122), .ZN(n1221) );
  NOR4_X1 U1240 ( .A1(n895), .A2(n894), .A3(n897), .A4(n1221), .ZN(n1225) );
  NAND2_X1 U1241 ( .A1(n1226), .A2(n1225), .ZN(n1271) );
  INV_X1 U1242 ( .A(n1275), .ZN(n1273) );
  NOR4_X1 U1243 ( .A1(n2059), .A2(n2064), .A3(n2063), .A4(n2062), .ZN(n1228)
         );
  NAND4_X1 U1244 ( .A1(n1266), .A2(n879), .A3(n865), .A4(n1228), .ZN(n1239) );
  INV_X1 U1245 ( .A(n1239), .ZN(n1246) );
  NOR4_X1 U1246 ( .A1(n860), .A2(n857), .A3(n881), .A4(n866), .ZN(n1230) );
  NOR4_X1 U1247 ( .A1(n1274), .A2(n1276), .A3(n880), .A4(n862), .ZN(n1229) );
  NAND2_X1 U1248 ( .A1(n1230), .A2(n1229), .ZN(n1264) );
  OAI21_X1 U1249 ( .B1(n1246), .B2(n1264), .A(n2074), .ZN(n1258) );
  INV_X1 U1250 ( .A(n1258), .ZN(n1244) );
  NAND4_X1 U1251 ( .A1(n1137), .A2(n1343), .A3(n1346), .A4(n1350), .ZN(n1231)
         );
  NOR4_X1 U1252 ( .A1(n1231), .A2(n2039), .A3(n2038), .A4(n2037), .ZN(n1234)
         );
  NOR4_X1 U1253 ( .A1(n876), .A2(n863), .A3(n858), .A4(n856), .ZN(n1233) );
  NOR4_X1 U1254 ( .A1(n877), .A2(n864), .A3(n859), .A4(n855), .ZN(n1232) );
  NAND2_X1 U1255 ( .A1(n1233), .A2(n1232), .ZN(n1290) );
  OAI21_X1 U1256 ( .B1(n1234), .B2(n1290), .A(n2021), .ZN(n1259) );
  NAND2_X1 U1257 ( .A1(n2078), .A2(n1275), .ZN(n1363) );
  NAND2_X1 U1258 ( .A1(n1236), .A2(n1235), .ZN(n1277) );
  NOR4_X1 U1259 ( .A1(n2073), .A2(n2072), .A3(n2071), .A4(n2070), .ZN(n1238)
         );
  NOR4_X1 U1260 ( .A1(n2069), .A2(n2068), .A3(n2067), .A4(n2066), .ZN(n1237)
         );
  NAND2_X1 U1261 ( .A1(n1238), .A2(n1237), .ZN(n1286) );
  OAI22_X1 U1262 ( .A1(n1264), .A2(n1277), .B1(n1286), .B2(n1271), .ZN(n1242)
         );
  NOR3_X1 U1263 ( .A1(n1240), .A2(n1239), .A3(n1278), .ZN(n1241) );
  AOI211_X1 U1264 ( .C1(n1259), .C2(n1363), .A(n1116), .B(n1278), .ZN(n1243)
         );
  OAI221_X1 U1265 ( .B1(n1284), .B2(n1271), .C1(n1273), .C2(n1244), .A(n1243), 
        .ZN(n1245) );
  INV_X1 U1266 ( .A(n1245), .ZN(n1249) );
  NAND2_X1 U1268 ( .A1(n1246), .A2(n1129), .ZN(n1287) );
  OAI21_X1 U1269 ( .B1(n1264), .B2(n1287), .A(n1271), .ZN(n1256) );
  OAI21_X1 U1271 ( .B1(n2607), .B2(n2521), .A(n2608), .ZN(n1248) );
  NAND2_X1 U1272 ( .A1(n2588), .A2(n1248), .ZN(n1937) );
  NAND2_X1 U1273 ( .A1(n2588), .A2(n1937), .ZN(n1250) );
  MUX2_X1 U1274 ( .A(n2452), .B(n1250), .S(n1193), .Z(n2032) );
  MUX2_X1 U1275 ( .A(n2451), .B(operands_i[31]), .S(n1168), .Z(n2022) );
  NAND2_X1 U1277 ( .A1(n2485), .A2(n2641), .ZN(n1254) );
  XOR2_X1 U1278 ( .A(n2485), .B(n2486), .Z(n1253) );
  MUX2_X1 U1279 ( .A(n1254), .B(n1253), .S(n2378), .Z(n1255) );
  XOR2_X1 U1280 ( .A(n1255), .B(n2451), .Z(n1958) );
  AOI21_X1 U1281 ( .B1(n2485), .B2(n2486), .A(n2007), .ZN(n1957) );
  XOR2_X1 U1282 ( .A(n1958), .B(n1957), .Z(n1511) );
  NAND4_X1 U1283 ( .A1(n2638), .A2(n1511), .A3(n2453), .A4(n2520), .ZN(n1938)
         );
  NAND3_X1 U1284 ( .A1(n1129), .A2(n865), .A3(n1258), .ZN(n1263) );
  NOR4_X1 U1285 ( .A1(n2125), .A2(n1284), .A3(n1278), .A4(n1271), .ZN(n1260)
         );
  AOI211_X1 U1286 ( .C1(n1261), .C2(n1125), .A(n1260), .B(n1116), .ZN(n1262)
         );
  OAI211_X1 U1287 ( .C1(n1937), .C2(n1938), .A(n2450), .B(n2376), .ZN(n2001)
         );
  NAND3_X1 U1288 ( .A1(n2074), .A2(n1286), .A3(n1264), .ZN(n1265) );
  NAND2_X1 U1289 ( .A1(n1275), .A2(n1265), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_info_a_is_normal_) );
  NOR2_X1 U1290 ( .A1(n1273), .A2(n865), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[6]) );
  NOR2_X1 U1291 ( .A1(n1273), .A2(n879), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[5]) );
  NOR2_X1 U1292 ( .A1(n1273), .A2(n1266), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[4]) );
  NOR2_X1 U1293 ( .A1(n1273), .A2(n1267), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[3]) );
  NOR2_X1 U1294 ( .A1(n1273), .A2(n1268), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[2]) );
  NOR2_X1 U1295 ( .A1(n1273), .A2(n1269), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[1]) );
  NOR2_X1 U1296 ( .A1(n1273), .A2(n1270), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[0]) );
  INV_X1 U1297 ( .A(n1271), .ZN(n1272) );
  INV_X1 U1298 ( .A(n1277), .ZN(n1283) );
  NOR3_X1 U1299 ( .A1(n1272), .A2(n1283), .A3(n1278), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_info_b_is_normal_) );
  NOR2_X1 U1300 ( .A1(n1273), .A2(n881), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[14]) );
  NAND2_X1 U1301 ( .A1(n866), .A2(n1275), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[13]) );
  NAND2_X1 U1302 ( .A1(n860), .A2(n1275), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[12]) );
  NAND2_X1 U1303 ( .A1(n857), .A2(n1275), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[11]) );
  NAND2_X1 U1304 ( .A1(n880), .A2(n1275), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[10]) );
  NAND2_X1 U1305 ( .A1(n862), .A2(n1275), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[9]) );
  NAND2_X1 U1306 ( .A1(n1274), .A2(n1275), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[8]) );
  NAND2_X1 U1307 ( .A1(n1276), .A2(n1275), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[7]) );
  NOR3_X1 U1308 ( .A1(n1284), .A2(n1278), .A3(n1277), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_info_b_is_subnormal_) );
  INV_X1 U1309 ( .A(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_1_), .ZN(n1280) );
  INV_X1 U1310 ( .A(n1286), .ZN(n1279) );
  NAND2_X1 U1311 ( .A1(n1279), .A2(n1129), .ZN(n1311) );
  NAND2_X1 U1312 ( .A1(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_0_), .A2(n1311), .ZN(n1308) );
  OAI22_X1 U1313 ( .A1(n1280), .A2(n1311), .B1(n1308), .B2(n1280), .ZN(n1306)
         );
  NAND2_X1 U1314 ( .A1(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_5_), .A2(n1107), .ZN(n1299) );
  INV_X1 U1315 ( .A(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_6_), .ZN(n1282) );
  INV_X1 U1316 ( .A(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_7_), .ZN(n1281) );
  OAI21_X1 U1317 ( .B1(n1299), .B2(n1282), .A(n1281), .ZN(n1301) );
  NAND3_X1 U1318 ( .A1(n1284), .A2(n2058), .A3(n1283), .ZN(n1285) );
  OAI21_X1 U1319 ( .B1(n1287), .B2(n1286), .A(n1285), .ZN(n1288) );
  OAI21_X1 U1320 ( .B1(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_8_), .B2(n1301), .A(n1313), .ZN(n2097) );
  MUX2_X1 U1321 ( .A(n2448), .B(n2449), .S(n1194), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__9_) );
  XOR2_X1 U1322 ( .A(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_4_), .B(n1106), .Z(n1289) );
  NAND2_X1 U1323 ( .A1(n1289), .A2(n1313), .ZN(n1557) );
  INV_X1 U1324 ( .A(n1557), .ZN(n2107) );
  MUX2_X1 U1325 ( .A(n2447), .B(n2587), .S(n1193), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__4_) );
  NAND2_X1 U1326 ( .A1(n2054), .A2(n1363), .ZN(n1297) );
  INV_X1 U1327 ( .A(n1297), .ZN(n1293) );
  NAND4_X1 U1328 ( .A1(n876), .A2(n863), .A3(n858), .A4(n856), .ZN(n1292) );
  NAND4_X1 U1329 ( .A1(n877), .A2(n864), .A3(n859), .A4(n855), .ZN(n1291) );
  OAI211_X1 U1330 ( .C1(n1292), .C2(n1291), .A(n1290), .B(n1125), .ZN(n1333)
         );
  NAND2_X1 U1331 ( .A1(n1134), .A2(n2053), .ZN(n1546) );
  INV_X1 U1332 ( .A(n1546), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_addend[8]) );
  INV_X1 U1333 ( .A(n1549), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_addend[7]) );
  INV_X1 U1334 ( .A(n1552), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_addend[6]) );
  NAND2_X1 U1335 ( .A1(n2051), .A2(n1363), .ZN(n1294) );
  XOR2_X1 U1336 ( .A(n1294), .B(n1132), .Z(n1555) );
  INV_X1 U1337 ( .A(n1555), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_addend[5]) );
  INV_X1 U1338 ( .A(n1558), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_addend[4]) );
  NAND2_X1 U1339 ( .A1(n2057), .A2(n1363), .ZN(n1295) );
  XOR2_X1 U1340 ( .A(n1295), .B(n1128), .Z(n1561) );
  INV_X1 U1341 ( .A(n1561), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_addend[3]) );
  INV_X1 U1342 ( .A(n1564), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_addend[2]) );
  NAND2_X1 U1343 ( .A1(n2055), .A2(n1363), .ZN(n1296) );
  XOR2_X1 U1344 ( .A(n1296), .B(n1113), .Z(n1567) );
  INV_X1 U1345 ( .A(n1567), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_addend[1]) );
  INV_X1 U1346 ( .A(n1333), .ZN(n1337) );
  XOR2_X1 U1347 ( .A(n1297), .B(n1337), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_addend[0]) );
  XOR2_X1 U1348 ( .A(n1301), .B(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_8_), .Z(n1298) );
  NAND2_X1 U1349 ( .A1(n1313), .A2(n1298), .ZN(n2099) );
  INV_X1 U1350 ( .A(n1299), .ZN(n1302) );
  NAND3_X1 U1351 ( .A1(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_7_), .A2(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_6_), .A3(n1302), .ZN(n1300) );
  NAND3_X1 U1352 ( .A1(n1313), .A2(n1301), .A3(n1300), .ZN(n2101) );
  XOR2_X1 U1353 ( .A(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_6_), .B(n1302), .Z(n1303) );
  NAND2_X1 U1354 ( .A1(n1303), .A2(n1313), .ZN(n1551) );
  INV_X1 U1355 ( .A(n1551), .ZN(n2103) );
  XOR2_X1 U1356 ( .A(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_5_), .B(n1107), .Z(n1304) );
  NAND2_X1 U1357 ( .A1(n1304), .A2(n1313), .ZN(n1554) );
  INV_X1 U1358 ( .A(n1554), .ZN(n2105) );
  XOR2_X1 U1359 ( .A(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_3_), .B(n1105), .Z(n1305) );
  NAND2_X1 U1360 ( .A1(n1305), .A2(n1313), .ZN(n1560) );
  INV_X1 U1361 ( .A(n1560), .ZN(n2109) );
  XOR2_X1 U1362 ( .A(n893), .B(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_2_), .Z(n1307) );
  NAND2_X1 U1363 ( .A1(n1313), .A2(n1307), .ZN(n1563) );
  INV_X1 U1364 ( .A(n1563), .ZN(n2111) );
  XOR2_X1 U1365 ( .A(
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_1_), .B(n1311), .Z(n1309) );
  NAND2_X1 U1366 ( .A1(n1313), .A2(n1310), .ZN(n2113) );
  NAND2_X1 U1367 ( .A1(n1313), .A2(n1312), .ZN(n2115) );
  NAND2_X1 U1368 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N154), .A2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[3]), .ZN(n1323) );
  INV_X1 U1369 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[6]), .ZN(n1319) );
  NAND3_X1 U1372 ( .A1(n2581), .A2(n2621), .A3(n2659), .ZN(n1316) );
  INV_X1 U1374 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[4]), .ZN(n1318) );
  INV_X1 U1375 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[5]), .ZN(n1317) );
  NAND2_X1 U1376 ( .A1(n1318), .A2(n1317), .ZN(n1514) );
  NOR3_X1 U1377 ( .A1(n1316), .A2(n2639), .A3(n2506), .ZN(n1322) );
  NOR3_X1 U1378 ( .A1(n1319), .A2(n1318), .A3(n1317), .ZN(n1320) );
  NAND3_X1 U1379 ( .A1(n2541), .A2(n2540), .A3(n2445), .ZN(n1321) );
  NAND2_X1 U1380 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[9]), .A2(n1321), .ZN(n1329) );
  OAI21_X1 U1381 ( .B1(n926), .B2(n1322), .A(n1329), .ZN(n1330) );
  INV_X1 U1382 ( .A(n1330), .ZN(n1328) );
  NAND3_X1 U1383 ( .A1(n2537), .A2(n2507), .A3(n1328), .ZN(n1324) );
  INV_X1 U1384 ( .A(n1579), .ZN(n1441) );
  OAI21_X1 U1387 ( .B1(n2639), .B2(n1095), .A(n1328), .ZN(n1327) );
  NAND2_X1 U1388 ( .A1(n1327), .A2(n1329), .ZN(n1577) );
  INV_X1 U1389 ( .A(n1577), .ZN(n1410) );
  NAND2_X1 U1390 ( .A1(n1441), .A2(n1410), .ZN(n1400) );
  NAND2_X1 U1391 ( .A1(n1400), .A2(n1511), .ZN(n1362) );
  INV_X1 U1392 ( .A(n1511), .ZN(n1443) );
  INV_X1 U1393 ( .A(n1400), .ZN(n1384) );
  NAND2_X1 U1394 ( .A1(n1384), .A2(n1176), .ZN(n1360) );
  NAND2_X1 U1396 ( .A1(n1328), .A2(n2645), .ZN(n1338) );
  NAND2_X1 U1398 ( .A1(n1328), .A2(n2649), .ZN(n1336) );
  OAI21_X1 U1399 ( .B1(n2647), .B2(n1330), .A(n1329), .ZN(n1575) );
  INV_X1 U1400 ( .A(n1575), .ZN(n1380) );
  NAND2_X1 U1401 ( .A1(n1101), .A2(n1380), .ZN(n1409) );
  INV_X1 U1402 ( .A(n1409), .ZN(n1393) );
  MUX2_X1 U1403 ( .A(n1176), .B(n1360), .S(n1393), .Z(n1332) );
  NAND2_X1 U1404 ( .A1(n1362), .A2(n1332), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[27]) );
  NAND2_X1 U1405 ( .A1(n1336), .A2(n2520), .ZN(n1357) );
  OAI22_X1 U1406 ( .A1(n1357), .A2(n2542), .B1(n1336), .B2(n2375), .ZN(n1344)
         );
  NAND2_X1 U1407 ( .A1(n1344), .A2(n1338), .ZN(n1413) );
  INV_X1 U1408 ( .A(n1413), .ZN(n1334) );
  MUX2_X1 U1409 ( .A(n1176), .B(n1360), .S(n1100), .Z(n1335) );
  NAND2_X1 U1410 ( .A1(n1362), .A2(n1335), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[26]) );
  INV_X1 U1411 ( .A(n1336), .ZN(n1581) );
  NAND2_X1 U1412 ( .A1(n1581), .A2(n2520), .ZN(n1369) );
  OAI22_X1 U1413 ( .A1(n1369), .A2(n2542), .B1(n1357), .B2(n2561), .ZN(n1347)
         );
  INV_X1 U1414 ( .A(n888), .ZN(n1340) );
  NAND2_X1 U1415 ( .A1(n2586), .A2(n1336), .ZN(n1339) );
  MUX2_X1 U1416 ( .A(n1340), .B(n1339), .S(n1583), .Z(n1416) );
  INV_X1 U1417 ( .A(n1416), .ZN(n1341) );
  MUX2_X1 U1418 ( .A(n1176), .B(n1360), .S(n1097), .Z(n1342) );
  NAND2_X1 U1419 ( .A1(n1362), .A2(n1342), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[25]) );
  OAI22_X1 U1420 ( .A1(n887), .A2(n2561), .B1(n1357), .B2(n2562), .ZN(n1351)
         );
  MUX2_X1 U1421 ( .A(n1351), .B(n1344), .S(n1583), .Z(n1388) );
  NAND2_X1 U1422 ( .A1(n1380), .A2(n1388), .ZN(n1397) );
  MUX2_X1 U1423 ( .A(n1360), .B(n1176), .S(n1397), .Z(n1345) );
  OAI22_X1 U1424 ( .A1(n1357), .A2(n2563), .B1(n1369), .B2(n2562), .ZN(n1358)
         );
  MUX2_X1 U1425 ( .A(n1358), .B(n1347), .S(n1583), .Z(n1371) );
  OAI22_X1 U1426 ( .A1(n1371), .A2(n1575), .B1(n1380), .B2(n1101), .ZN(n1348)
         );
  INV_X1 U1427 ( .A(n1348), .ZN(n1424) );
  MUX2_X1 U1428 ( .A(n1176), .B(n1360), .S(n1424), .Z(n1349) );
  NAND2_X1 U1429 ( .A1(n1362), .A2(n1349), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[23]) );
  OAI22_X1 U1430 ( .A1(n1369), .A2(n2563), .B1(n2643), .B2(n1357), .ZN(n1365)
         );
  MUX2_X1 U1431 ( .A(n1365), .B(n1351), .S(n1583), .Z(n1352) );
  INV_X1 U1432 ( .A(n1352), .ZN(n1375) );
  MUX2_X1 U1433 ( .A(n1413), .B(n1375), .S(n1380), .Z(n1353) );
  INV_X1 U1434 ( .A(n1353), .ZN(n1426) );
  MUX2_X1 U1435 ( .A(n1176), .B(n1360), .S(n1426), .Z(n1354) );
  NAND2_X1 U1436 ( .A1(n1362), .A2(n1354), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[22]) );
  OAI22_X1 U1437 ( .A1(n1357), .A2(n2644), .B1(n887), .B2(n2643), .ZN(n1370)
         );
  MUX2_X1 U1438 ( .A(n1370), .B(n1358), .S(n1583), .Z(n1359) );
  INV_X1 U1439 ( .A(n1359), .ZN(n1378) );
  MUX2_X1 U1440 ( .A(n1416), .B(n1378), .S(n1380), .Z(n1431) );
  INV_X1 U1441 ( .A(n1431), .ZN(n1405) );
  MUX2_X1 U1442 ( .A(n1176), .B(n1360), .S(n1405), .Z(n1361) );
  NAND2_X1 U1443 ( .A1(n1362), .A2(n1361), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[21]) );
  NAND2_X1 U1444 ( .A1(n1579), .A2(n1511), .ZN(n1392) );
  NAND2_X1 U1445 ( .A1(n1441), .A2(n1176), .ZN(n1390) );
  MUX2_X1 U1446 ( .A(n2454), .B(n2455), .S(n1581), .Z(n1364) );
  NAND2_X1 U1447 ( .A1(n1364), .A2(n2520), .ZN(n1373) );
  INV_X1 U1448 ( .A(n1365), .ZN(n1366) );
  MUX2_X1 U1449 ( .A(n1373), .B(n1366), .S(n1583), .Z(n1398) );
  INV_X1 U1450 ( .A(n1398), .ZN(n1425) );
  MUX2_X1 U1451 ( .A(n1388), .B(n1425), .S(n1380), .Z(n1367) );
  MUX2_X1 U1452 ( .A(n1176), .B(n1390), .S(n1098), .Z(n1368) );
  NAND2_X1 U1453 ( .A1(n1392), .A2(n1368), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[20]) );
  MUX2_X1 U1454 ( .A(n1118), .B(n1370), .S(n1583), .Z(n1434) );
  MUX2_X1 U1455 ( .A(n1371), .B(n1434), .S(n1380), .Z(n1423) );
  AOI22_X1 U1456 ( .A1(n1091), .A2(n1393), .B1(n1384), .B2(n1423), .ZN(n1372)
         );
  XOR2_X1 U1457 ( .A(n1176), .B(n1372), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[19]) );
  INV_X1 U1458 ( .A(n1373), .ZN(n1374) );
  NAND2_X1 U1459 ( .A1(n1583), .A2(n1374), .ZN(n1436) );
  MUX2_X1 U1460 ( .A(n1375), .B(n1436), .S(n1380), .Z(n1376) );
  INV_X1 U1461 ( .A(n1376), .ZN(n1427) );
  AOI22_X1 U1462 ( .A1(n1100), .A2(n1091), .B1(n1384), .B2(n1427), .ZN(n1377)
         );
  XOR2_X1 U1463 ( .A(n1176), .B(n1377), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[18]) );
  NAND2_X1 U1464 ( .A1(n1583), .A2(n1118), .ZN(n1437) );
  MUX2_X1 U1465 ( .A(n1378), .B(n1437), .S(n1380), .Z(n1430) );
  INV_X1 U1466 ( .A(n1430), .ZN(n1418) );
  AOI22_X1 U1467 ( .A1(n1097), .A2(n1091), .B1(n1384), .B2(n1418), .ZN(n1379)
         );
  XOR2_X1 U1468 ( .A(n1176), .B(n1379), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[17]) );
  INV_X1 U1469 ( .A(n1388), .ZN(n1382) );
  NAND2_X1 U1470 ( .A1(n1380), .A2(n1577), .ZN(n1417) );
  NAND3_X1 U1471 ( .A1(n1410), .A2(n1575), .A3(n1425), .ZN(n1381) );
  OAI21_X1 U1472 ( .B1(n1382), .B2(n1417), .A(n1381), .ZN(n1421) );
  MUX2_X1 U1473 ( .A(n1176), .B(n1390), .S(n1421), .Z(n1383) );
  AOI22_X1 U1474 ( .A1(n1424), .A2(n1091), .B1(n1093), .B2(n1434), .ZN(n1385)
         );
  XOR2_X1 U1475 ( .A(n1176), .B(n1385), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[15]) );
  INV_X1 U1476 ( .A(n1436), .ZN(n1403) );
  AOI22_X1 U1477 ( .A1(n1093), .A2(n1403), .B1(n1091), .B2(n1426), .ZN(n1386)
         );
  XOR2_X1 U1478 ( .A(n1176), .B(n1386), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[14]) );
  INV_X1 U1479 ( .A(n1437), .ZN(n1406) );
  AOI22_X1 U1480 ( .A1(n1093), .A2(n1406), .B1(n1091), .B2(n1405), .ZN(n1387)
         );
  XOR2_X1 U1481 ( .A(n1176), .B(n1387), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[13]) );
  NAND3_X1 U1482 ( .A1(n1577), .A2(n1575), .A3(n1388), .ZN(n1389) );
  OAI21_X1 U1483 ( .B1(n1398), .B2(n1417), .A(n1389), .ZN(n1432) );
  MUX2_X1 U1484 ( .A(n1176), .B(n1390), .S(n1432), .Z(n1391) );
  AOI22_X1 U1485 ( .A1(n1393), .A2(n1094), .B1(n1091), .B2(n1423), .ZN(n1394)
         );
  XOR2_X1 U1486 ( .A(n1443), .B(n1394), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[11]) );
  AOI22_X1 U1487 ( .A1(n1100), .A2(n1094), .B1(n1091), .B2(n1427), .ZN(n1395)
         );
  XOR2_X1 U1488 ( .A(n1443), .B(n1395), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[10]) );
  AOI22_X1 U1489 ( .A1(n1097), .A2(n1094), .B1(n1091), .B2(n1418), .ZN(n1396)
         );
  XOR2_X1 U1490 ( .A(n1443), .B(n1396), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[9]) );
  OAI21_X1 U1491 ( .B1(n1398), .B2(n1579), .A(n1397), .ZN(n1399) );
  NAND3_X1 U1492 ( .A1(n1400), .A2(n1417), .A3(n1399), .ZN(n1401) );
  XOR2_X1 U1493 ( .A(n1401), .B(n1443), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[8]) );
  AOI22_X1 U1494 ( .A1(n1424), .A2(n1094), .B1(n1092), .B2(n1434), .ZN(n1402)
         );
  XOR2_X1 U1495 ( .A(n1443), .B(n1402), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[7]) );
  AOI22_X1 U1496 ( .A1(n1403), .A2(n1092), .B1(n1094), .B2(n1426), .ZN(n1404)
         );
  XOR2_X1 U1497 ( .A(n1443), .B(n1404), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[6]) );
  AOI22_X1 U1498 ( .A1(n1406), .A2(n1092), .B1(n1094), .B2(n1405), .ZN(n1407)
         );
  NAND2_X1 U1500 ( .A1(n1098), .A2(n1579), .ZN(n1408) );
  XOR2_X1 U1501 ( .A(n1408), .B(n1443), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[4]) );
  NOR2_X1 U1502 ( .A1(n1410), .A2(n1409), .ZN(n1411) );
  AOI22_X1 U1503 ( .A1(n1094), .A2(n1423), .B1(n1411), .B2(n1579), .ZN(n1412)
         );
  XOR2_X1 U1504 ( .A(n1443), .B(n1412), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[3]) );
  NOR2_X1 U1505 ( .A1(n1417), .A2(n1413), .ZN(n1414) );
  AOI22_X1 U1506 ( .A1(n1094), .A2(n1427), .B1(n1414), .B2(n1579), .ZN(n1415)
         );
  XOR2_X1 U1507 ( .A(n1443), .B(n1415), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[2]) );
  NOR2_X1 U1508 ( .A1(n1417), .A2(n1416), .ZN(n1419) );
  AOI22_X1 U1509 ( .A1(n1419), .A2(n1579), .B1(n1094), .B2(n1418), .ZN(n1420)
         );
  NAND2_X1 U1510 ( .A1(n1421), .A2(n1579), .ZN(n1422) );
  XOR2_X1 U1511 ( .A(n1422), .B(n1443), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[0]) );
  INV_X1 U1512 ( .A(n1423), .ZN(n1429) );
  NAND4_X1 U1513 ( .A1(n1431), .A2(n1430), .A3(n1429), .A4(n1428), .ZN(n1433)
         );
  AOI21_X1 U1514 ( .B1(n1433), .B2(n1577), .A(n1432), .ZN(n1440) );
  INV_X1 U1515 ( .A(n1434), .ZN(n1435) );
  NAND3_X1 U1516 ( .A1(n1437), .A2(n1436), .A3(n1435), .ZN(n1438) );
  NAND3_X1 U1517 ( .A1(n1094), .A2(n1575), .A3(n1438), .ZN(n1439) );
  OAI21_X1 U1518 ( .B1(n1441), .B2(n1440), .A(n1439), .ZN(n1596) );
  NOR2_X1 U1519 ( .A1(n1596), .A2(n1176), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_inject_carry_in) );
  INV_X1 U1520 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[28]), .ZN(n1442) );
  NAND3_X1 U1521 ( .A1(n1511), .A2(n1961), .A3(n1442), .ZN(n1598) );
  OAI21_X1 U1523 ( .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[28]), .B2(n1176), .A(n1194), .ZN(n1597) );
  AOI22_X1 U1524 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N235), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[16]), .B2(n1593), .ZN(n1444) );
  OAI21_X1 U1525 ( .B1(n2569), .B2(n1194), .A(n1444), .ZN(n1700) );
  AOI22_X1 U1526 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N232), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[13]), .B2(n1179), .ZN(n1445) );
  OAI21_X1 U1527 ( .B1(n2547), .B2(n1194), .A(n1445), .ZN(n1673) );
  AOI22_X1 U1530 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N237), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[18]), .B2(n1179), .ZN(n1447) );
  OAI21_X1 U1531 ( .B1(n2567), .B2(n1193), .A(n1447), .ZN(n1649) );
  AOI22_X1 U1532 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N233), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[14]), .B2(n1179), .ZN(n1448) );
  OAI21_X1 U1533 ( .B1(n2626), .B2(n1193), .A(n1448), .ZN(n1652) );
  AOI22_X1 U1534 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N222), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[3]), .B2(n1593), .ZN(n1449) );
  OAI21_X1 U1535 ( .B1(n2578), .B2(n1193), .A(n1449), .ZN(n1680) );
  AOI22_X1 U1536 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N230), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[11]), .B2(n1179), .ZN(n1450) );
  OAI21_X1 U1537 ( .B1(n2565), .B2(n1194), .A(n1450), .ZN(n1686) );
  AOI22_X1 U1538 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N223), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[4]), .B2(n1179), .ZN(n1451) );
  OAI21_X1 U1539 ( .B1(n2595), .B2(n1961), .A(n1451), .ZN(n1167) );
  AOI22_X1 U1540 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N234), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[15]), .B2(n1179), .ZN(n1452) );
  OAI21_X1 U1541 ( .B1(n2577), .B2(n1193), .A(n1452), .ZN(n1035) );
  AOI22_X1 U1542 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N224), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[5]), .B2(n1179), .ZN(n1453) );
  OAI21_X1 U1543 ( .B1(n2549), .B2(n1961), .A(n1453), .ZN(n1161) );
  AOI22_X1 U1544 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N231), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[12]), .B2(n1179), .ZN(n1454) );
  OAI21_X1 U1545 ( .B1(n2620), .B2(n1961), .A(n1454), .ZN(n1162) );
  AOI22_X1 U1546 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N225), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[6]), .B2(n1593), .ZN(n1455) );
  OAI21_X1 U1547 ( .B1(n2572), .B2(n1961), .A(n1455), .ZN(n1645) );
  AOI22_X1 U1548 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N227), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[8]), .B2(n1178), .ZN(n1456) );
  OAI21_X1 U1549 ( .B1(n2571), .B2(n1194), .A(n1456), .ZN(n1683) );
  AOI22_X1 U1550 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N226), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[7]), .B2(n1178), .ZN(n1457) );
  OAI21_X1 U1551 ( .B1(n2548), .B2(n1961), .A(n1457), .ZN(n1682) );
  AOI22_X1 U1552 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N229), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[10]), .B2(n1178), .ZN(n1458) );
  OAI21_X1 U1553 ( .B1(n2546), .B2(n1961), .A(n1458), .ZN(n1643) );
  AOI22_X1 U1554 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N228), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[9]), .B2(n1178), .ZN(n1459) );
  OAI21_X1 U1555 ( .B1(n2627), .B2(n1193), .A(n1459), .ZN(n1669) );
  AOI22_X1 U1556 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N219), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[0]), .B2(n1178), .ZN(n1460) );
  OAI21_X1 U1557 ( .B1(n2574), .B2(n1192), .A(n1460), .ZN(n1697) );
  AOI22_X1 U1558 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N221), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[2]), .B2(n1178), .ZN(n1461) );
  OAI21_X1 U1559 ( .B1(n2573), .B2(n1961), .A(n1461), .ZN(n1678) );
  AOI22_X1 U1560 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N220), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[1]), .B2(n1178), .ZN(n1462) );
  OAI21_X1 U1561 ( .B1(n2551), .B2(n1193), .A(n1462), .ZN(n1696) );
  MUX2_X1 U1562 ( .A(n2426), .B(n2583), .S(n1194), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__3_) );
  MUX2_X1 U1563 ( .A(n2425), .B(n2582), .S(n1193), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__2_) );
  MUX2_X1 U1564 ( .A(n2424), .B(n2508), .S(n1194), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N309) );
  MUX2_X1 U1565 ( .A(n2423), .B(n2509), .S(n1194), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__1_) );
  MUX2_X1 U1566 ( .A(n2422), .B(n2584), .S(n1192), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__5_) );
  MUX2_X1 U1567 ( .A(n2421), .B(n2585), .S(n1192), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__6_) );
  MUX2_X1 U1568 ( .A(n2420), .B(n2446), .S(n1192), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__7_) );
  MUX2_X1 U1569 ( .A(n2419), .B(n2514), .S(n1192), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__8_) );
  NAND2_X1 U1570 ( .A1(n713), .A2(n714), .ZN(n1471) );
  NAND2_X1 U1571 ( .A1(n731), .A2(n730), .ZN(n1474) );
  NAND3_X1 U1574 ( .A1(n1121), .A2(n1467), .A3(n719), .ZN(n1477) );
  NAND2_X1 U1575 ( .A1(n727), .A2(n726), .ZN(n1475) );
  INV_X1 U1576 ( .A(n1475), .ZN(n1466) );
  OAI21_X1 U1578 ( .B1(n1612), .B2(n1469), .A(n1481), .ZN(n1610) );
  INV_X1 U1579 ( .A(n1610), .ZN(n1607) );
  NAND2_X1 U1580 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__2_), .A2(n1607), .ZN(n1496) );
  NAND2_X1 U1581 ( .A1(n984), .A2(n875), .ZN(n1495) );
  OAI21_X1 U1582 ( .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__4_), .B2(n977), .A(n1495), .ZN(n1490) );
  NAND2_X1 U1583 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__3_), .A2(n1612), .ZN(n1498) );
  INV_X1 U1584 ( .A(n1498), .ZN(n1488) );
  INV_X1 U1585 ( .A(n1469), .ZN(n1476) );
  OAI22_X1 U1586 ( .A1(n1161), .A2(n1477), .B1(n1476), .B2(n1470), .ZN(n1472)
         );
  INV_X1 U1587 ( .A(n1471), .ZN(n1519) );
  AOI22_X1 U1588 ( .A1(n978), .A2(n1472), .B1(n967), .B2(n1519), .ZN(n1473) );
  AOI211_X1 U1589 ( .C1(n722), .C2(n1683), .A(n1476), .B(n1643), .ZN(n1479) );
  AOI21_X1 U1590 ( .B1(n718), .B2(n1167), .A(n1477), .ZN(n1478) );
  OAI211_X1 U1591 ( .C1(n729), .C2(n1666), .A(n731), .B(n1480), .ZN(n1483) );
  OAI211_X1 U1592 ( .C1(n725), .C2(n1673), .A(n1036), .B(n727), .ZN(n1482) );
  INV_X1 U1593 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N309), .ZN(n1603) );
  NAND2_X1 U1594 ( .A1(n1601), .A2(n1603), .ZN(n1505) );
  OAI21_X1 U1595 ( .B1(n1063), .B2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__1_), .A(n1505), .ZN(n1486) );
  INV_X1 U1596 ( .A(n1490), .ZN(n1487) );
  OAI21_X1 U1597 ( .B1(n1057), .B2(n1488), .A(n1487), .ZN(n1489) );
  NAND2_X1 U1598 ( .A1(n2532), .A2(n2564), .ZN(n1494) );
  INV_X1 U1599 ( .A(n1494), .ZN(n1493) );
  XOR2_X1 U1601 ( .A(n2448), .B(n2599), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N298) );
  OAI21_X1 U1603 ( .B1(n1493), .B2(n2612), .A(n1081), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N295) );
  OAI21_X1 U1604 ( .B1(n2532), .B2(n2564), .A(n1494), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N294) );
  INV_X1 U1605 ( .A(n1495), .ZN(n1499) );
  OAI21_X1 U1606 ( .B1(n944), .B2(n1499), .A(n1498), .ZN(n1501) );
  XOR2_X1 U1607 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__4_), .B(n1060), .Z(n1500) );
  XOR2_X1 U1608 ( .A(n1612), .B(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__3_), .Z(n1502) );
  XOR2_X1 U1609 ( .A(n916), .B(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__2_), .Z(n1504) );
  XOR2_X1 U1610 ( .A(n1504), .B(n952), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N291) );
  OAI21_X1 U1611 ( .B1(n992), .B2(n1603), .A(n1049), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N289) );
  MUX2_X1 U1612 ( .A(n2418), .B(n926), .S(n1192), .Z(n1506) );
  MUX2_X1 U1613 ( .A(n2417), .B(n2535), .S(n1192), .Z(n1507) );
  MUX2_X1 U1614 ( .A(n2416), .B(n2536), .S(n1192), .Z(n1535) );
  MUX2_X1 U1615 ( .A(n2415), .B(n2537), .S(n1192), .Z(n1536) );
  MUX2_X1 U1616 ( .A(n2414), .B(n2538), .S(n1193), .Z(n883) );
  MUX2_X1 U1617 ( .A(n2413), .B(n2539), .S(n1193), .Z(n1508) );
  MUX2_X1 U1618 ( .A(n2412), .B(n2540), .S(n1193), .Z(n1509) );
  MUX2_X1 U1619 ( .A(n2411), .B(n2541), .S(n1192), .Z(n1510) );
  MUX2_X1 U1620 ( .A(n2410), .B(n1511), .S(n1193), .Z(n2031) );
  MUX2_X1 U1621 ( .A(n2409), .B(n2533), .S(n1193), .Z(n1512) );
  MUX2_X1 U1622 ( .A(n2408), .B(n2534), .S(n1961), .Z(n1513) );
  NOR4_X1 U1624 ( .A1(n2541), .A2(n2540), .A3(n2539), .A4(n2506), .ZN(n1515)
         );
  NAND2_X1 U1625 ( .A1(n1543), .A2(n1192), .ZN(n1569) );
  OAI22_X1 U1626 ( .A1(n2617), .A2(n1569), .B1(n2636), .B2(n1961), .ZN(n1542)
         );
  NAND3_X1 U1627 ( .A1(n1159), .A2(n712), .A3(n1519), .ZN(n1534) );
  MUX2_X1 U1628 ( .A(n2612), .B(n2422), .S(n2532), .Z(n1526) );
  INV_X1 U1629 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N289), .ZN(n1522) );
  AOI211_X1 U1630 ( .C1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__6_), .C2(n1523), .A(n945), .B(n1522), .ZN(n1524) );
  NAND2_X1 U1635 ( .A1(n1533), .A2(n2407), .ZN(n1600) );
  OAI211_X1 U1636 ( .C1(n2646), .C2(n2650), .A(n2410), .B(n1136), .ZN(n1541)
         );
  NAND4_X1 U1637 ( .A1(n2648), .A2(n2619), .A3(n2611), .A4(n1135), .ZN(n1540)
         );
  NAND3_X1 U1638 ( .A1(n2650), .A2(n2646), .A3(n2648), .ZN(n1537) );
  NOR3_X1 U1639 ( .A1(n1537), .A2(n2415), .A3(n2416), .ZN(n1538) );
  NAND3_X1 U1640 ( .A1(n1136), .A2(n1135), .A3(n1538), .ZN(n1539) );
  NAND2_X1 U1641 ( .A1(n1164), .A2(n1624), .ZN(n1619) );
  INV_X1 U1642 ( .A(n1624), .ZN(n1574) );
  AOI22_X1 U1643 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N308), .A2(n1621), .B1(n1574), .B2(n2374), .ZN(n1660) );
  INV_X1 U1644 ( .A(n1660), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_9_) );
  INV_X1 U1645 ( .A(n1543), .ZN(n1544) );
  NAND2_X1 U1646 ( .A1(n1544), .A2(n1192), .ZN(n1571) );
  OAI222_X1 U1648 ( .A1(n1571), .A2(n2518), .B1(n2613), .B2(n1569), .C1(n2664), 
        .C2(n1192), .ZN(n1547) );
  AOI22_X1 U1649 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N307), .A2(n1621), .B1(n1574), .B2(n2372), .ZN(n1787) );
  INV_X1 U1650 ( .A(n1787), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_8_) );
  OAI222_X1 U1652 ( .A1(n2522), .A2(n1571), .B1(n2625), .B2(n1569), .C1(n2665), 
        .C2(n1192), .ZN(n1550) );
  AOI22_X1 U1653 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N306), .A2(n1621), .B1(n1574), .B2(n2371), .ZN(n1765) );
  INV_X1 U1654 ( .A(n1765), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_7_) );
  OAI222_X1 U1655 ( .A1(n2523), .A2(n1571), .B1(n1569), .B2(n2513), .C1(n2666), 
        .C2(n1192), .ZN(n1553) );
  AOI22_X1 U1656 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N305), .A2(n1621), .B1(n1574), .B2(n2370), .ZN(n1764) );
  INV_X1 U1657 ( .A(n1764), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_6_) );
  OAI222_X1 U1658 ( .A1(n2517), .A2(n1571), .B1(n1569), .B2(n2512), .C1(n2663), 
        .C2(n1192), .ZN(n1556) );
  AOI22_X1 U1659 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N304), .A2(n1621), .B1(n1574), .B2(n2369), .ZN(n1763) );
  INV_X1 U1660 ( .A(n1763), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_5_) );
  OAI222_X1 U1661 ( .A1(n2524), .A2(n1571), .B1(n1569), .B2(n2519), .C1(n2667), 
        .C2(n1192), .ZN(n1559) );
  AOI22_X1 U1662 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N303), .A2(n1621), .B1(n1574), .B2(n2368), .ZN(n1759) );
  INV_X1 U1663 ( .A(n1759), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_4_) );
  OAI222_X1 U1664 ( .A1(n2516), .A2(n1571), .B1(n1569), .B2(n2511), .C1(n2662), 
        .C2(n1193), .ZN(n1562) );
  AOI22_X1 U1665 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N302), .A2(n1621), .B1(n1574), .B2(n2367), .ZN(n1768) );
  INV_X1 U1666 ( .A(n1768), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_3_) );
  OAI222_X1 U1667 ( .A1(n2528), .A2(n1571), .B1(n1569), .B2(n2510), .C1(n2668), 
        .C2(n1192), .ZN(n1565) );
  AOI22_X1 U1668 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N301), .A2(n1621), .B1(n1574), .B2(n2366), .ZN(n1758) );
  INV_X1 U1669 ( .A(n1758), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_2_) );
  OAI222_X1 U1671 ( .A1(n2515), .A2(n1571), .B1(n2616), .B2(n1569), .C1(n2669), 
        .C2(n1193), .ZN(n1568) );
  AOI22_X1 U1672 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N300), .A2(n1621), .B1(n1574), .B2(n2365), .ZN(n1779) );
  INV_X1 U1673 ( .A(n1779), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_1_) );
  INV_X1 U1674 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_addend[0]), .ZN(n1572) );
  OAI222_X1 U1676 ( .A1(n2579), .A2(n1571), .B1(n2615), .B2(n1569), .C1(n2642), 
        .C2(n1192), .ZN(n1573) );
  INV_X1 U1677 ( .A(n1790), .ZN(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_549_A_0_) );
  MUX2_X1 U1678 ( .A(n2406), .B(n1575), .S(n1193), .Z(n1576) );
  MUX2_X1 U1679 ( .A(n2405), .B(n1577), .S(n1961), .Z(n1578) );
  MUX2_X1 U1680 ( .A(n2404), .B(n1579), .S(n1193), .Z(n1580) );
  MUX2_X1 U1681 ( .A(n2403), .B(n1581), .S(n1961), .Z(n1582) );
  MUX2_X1 U1682 ( .A(n2402), .B(n1583), .S(n1193), .Z(n1584) );
  AOI22_X1 U1683 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N244), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[25]), .B2(n1178), .ZN(n1585) );
  OAI21_X1 U1684 ( .B1(n2657), .B2(n1961), .A(n1585), .ZN(n1794) );
  AOI22_X1 U1685 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N246), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[27]), .B2(n1178), .ZN(n1586) );
  OAI21_X1 U1686 ( .B1(n2575), .B2(n1193), .A(n1586), .ZN(n624) );
  AOI22_X1 U1687 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N245), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[26]), .B2(n1178), .ZN(n1587) );
  OAI21_X1 U1688 ( .B1(n2655), .B2(n1192), .A(n1587), .ZN(n1654) );
  AOI22_X1 U1689 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N243), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[24]), .B2(n1178), .ZN(n1588) );
  OAI21_X1 U1690 ( .B1(n2658), .B2(n1193), .A(n1588), .ZN(n1806) );
  AOI22_X1 U1691 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N240), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[21]), .B2(n1178), .ZN(n1589) );
  OAI21_X1 U1692 ( .B1(n2656), .B2(n1192), .A(n1589), .ZN(n1796) );
  AOI22_X1 U1693 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N242), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[23]), .B2(n1179), .ZN(n1590) );
  OAI21_X1 U1694 ( .B1(n2651), .B2(n1192), .A(n1590), .ZN(n1805) );
  AOI22_X1 U1695 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N241), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[22]), .B2(n1179), .ZN(n1591) );
  OAI21_X1 U1696 ( .B1(n2654), .B2(n1192), .A(n1591), .ZN(n1656) );
  AOI22_X1 U1697 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N239), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[20]), .B2(n1179), .ZN(n1592) );
  OAI21_X1 U1698 ( .B1(n2653), .B2(n1192), .A(n1592), .ZN(n1803) );
  AOI22_X1 U1699 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N238), .A2(n1141), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[19]), .B2(n1179), .ZN(n1595) );
  OAI21_X1 U1700 ( .B1(n2652), .B2(n1192), .A(n1595), .ZN(n1802) );
  MUX2_X1 U1701 ( .A(n2393), .B(n2379), .S(n1961), .Z(n2075) );
  MUX2_X1 U1702 ( .A(n2392), .B(n2381), .S(n1193), .Z(n2028) );
  MUX2_X1 U1703 ( .A(n2391), .B(n2380), .S(n1961), .Z(n2026) );
  MUX2_X1 U1704 ( .A(n2390), .B(n1596), .S(n1193), .Z(n2077) );
  OAI21_X1 U1705 ( .B1(n1193), .B2(n2606), .A(n1599), .ZN(n2076) );
  OAI221_X1 U1706 ( .B1(n2631), .B2(n1624), .C1(n1625), .C2(n2580), .A(n1602), 
        .ZN(n1671) );
  INV_X1 U1707 ( .A(n1671), .ZN(n1695) );
  NAND3_X1 U1708 ( .A1(n1164), .A2(n1624), .A3(n2591), .ZN(n1604) );
  OAI221_X1 U1709 ( .B1(n2632), .B2(n1624), .C1(n1066), .C2(n2423), .A(n1604), 
        .ZN(n1605) );
  INV_X1 U1710 ( .A(n1605), .ZN(n1699) );
  NAND2_X1 U1711 ( .A1(n999), .A2(n1605), .ZN(n1808) );
  AOI22_X1 U1712 ( .A1(n1088), .A2(n2394), .B1(n1109), .B2(n2441), .ZN(n1606)
         );
  INV_X1 U1713 ( .A(n1866), .ZN(n1636) );
  XOR2_X1 U1714 ( .A(n949), .B(n952), .Z(n1608) );
  INV_X1 U1715 ( .A(n1726), .ZN(n1719) );
  NAND2_X1 U1716 ( .A1(n949), .A2(n953), .ZN(n1613) );
  INV_X1 U1717 ( .A(n1613), .ZN(n1615) );
  NAND2_X1 U1718 ( .A1(n1613), .A2(n1612), .ZN(n1622) );
  INV_X1 U1719 ( .A(n1622), .ZN(n1614) );
  AOI21_X1 U1720 ( .B1(n1615), .B2(n984), .A(n1614), .ZN(n1620) );
  NAND2_X1 U1721 ( .A1(n2423), .A2(n2425), .ZN(n1616) );
  INV_X1 U1722 ( .A(n1616), .ZN(n1617) );
  AOI21_X1 U1723 ( .B1(n1617), .B2(n2426), .A(n1115), .ZN(n1618) );
  INV_X1 U1724 ( .A(n1725), .ZN(n1723) );
  XOR2_X1 U1725 ( .A(n2447), .B(n1115), .Z(n1626) );
  INV_X1 U1726 ( .A(n1864), .ZN(n1801) );
  INV_X1 U1728 ( .A(n1688), .ZN(n1869) );
  NAND2_X1 U1729 ( .A1(n1719), .A2(n1725), .ZN(n1740) );
  INV_X1 U1730 ( .A(n1740), .ZN(n1713) );
  NAND2_X1 U1731 ( .A1(n1008), .A2(n1726), .ZN(n1744) );
  INV_X1 U1732 ( .A(n1744), .ZN(n1708) );
  AOI22_X1 U1733 ( .A1(n1088), .A2(n2437), .B1(n1109), .B2(n2440), .ZN(n1628)
         );
  OAI221_X1 U1734 ( .B1(n2569), .B2(n1027), .C1(n2547), .C2(n1138), .A(n1628), 
        .ZN(n1635) );
  NAND2_X1 U1735 ( .A1(n1725), .A2(n1726), .ZN(n1728) );
  INV_X1 U1736 ( .A(n1728), .ZN(n1709) );
  AOI22_X1 U1737 ( .A1(n1088), .A2(n2432), .B1(n1109), .B2(n2434), .ZN(n1629)
         );
  OAI221_X1 U1738 ( .B1(n2571), .B2(n1027), .C1(n2549), .C2(n1139), .A(n1629), 
        .ZN(n1685) );
  NAND2_X1 U1739 ( .A1(n1186), .A2(n2429), .ZN(n1739) );
  INV_X1 U1740 ( .A(n1739), .ZN(n1704) );
  OAI33_X1 U1741 ( .A1(n1146), .A2(n2578), .A3(n1726), .B1(n1144), .B2(n2573), 
        .B3(n1726), .ZN(n1631) );
  OAI33_X1 U1742 ( .A1(n1138), .A2(n2551), .A3(n1726), .B1(n1027), .B2(n2550), 
        .B3(n1726), .ZN(n1630) );
  AOI211_X1 U1743 ( .C1(n1704), .C2(n1726), .A(n1630), .B(n1631), .ZN(n1639)
         );
  NOR3_X1 U1744 ( .A1(n1069), .A2(n1028), .A3(n1725), .ZN(n1632) );
  OAI221_X1 U1745 ( .B1(n1023), .B2(n1750), .C1(n1869), .C2(n1870), .A(n1633), 
        .ZN(n1826) );
  AOI22_X1 U1746 ( .A1(n1088), .A2(n2397), .B1(n1149), .B2(n2396), .ZN(n1634)
         );
  OAI221_X1 U1747 ( .B1(n2658), .B2(n1027), .C1(n2656), .C2(n1022), .A(n1634), 
        .ZN(n1863) );
  INV_X1 U1748 ( .A(n1635), .ZN(n1871) );
  OAI22_X1 U1749 ( .A1(n1871), .A2(n1868), .B1(n1636), .B2(n1870), .ZN(n1637)
         );
  INV_X1 U1750 ( .A(n1685), .ZN(n1738) );
  NAND2_X1 U1751 ( .A1(n1738), .A2(n1708), .ZN(n1724) );
  NAND4_X1 U1752 ( .A1(n1733), .A2(n1724), .A3(n1723), .A4(n1864), .ZN(n1641)
         );
  INV_X1 U1753 ( .A(n1639), .ZN(n1745) );
  NAND4_X1 U1754 ( .A1(n1745), .A2(n1724), .A3(n1733), .A4(n1864), .ZN(n1640)
         );
  NAND2_X1 U1755 ( .A1(n1826), .A2(n929), .ZN(n1839) );
  AOI22_X1 U1756 ( .A1(n922), .A2(n2431), .B1(n1149), .B2(n2430), .ZN(n1644)
         );
  OAI221_X1 U1757 ( .B1(n2565), .B2(n1027), .C1(n2571), .C2(n1139), .A(n1644), 
        .ZN(n1706) );
  AOI22_X1 U1758 ( .A1(n1088), .A2(n2434), .B1(n1109), .B2(n2436), .ZN(n1646)
         );
  INV_X1 U1759 ( .A(n1720), .ZN(n1714) );
  AOI22_X1 U1760 ( .A1(n1088), .A2(n2428), .B1(n1109), .B2(n2427), .ZN(n1647)
         );
  OAI221_X1 U1761 ( .B1(n2578), .B2(n1809), .C1(n2574), .C2(n1138), .A(n1647), 
        .ZN(n1721) );
  AOI22_X1 U1762 ( .A1(n1714), .A2(n1726), .B1(n979), .B2(n1725), .ZN(n1648)
         );
  OAI211_X1 U1763 ( .C1(n1706), .C2(n1056), .A(n1728), .B(n1648), .ZN(n1730)
         );
  AOI22_X1 U1764 ( .A1(n1183), .A2(n2441), .B1(n1143), .B2(n2442), .ZN(n1650)
         );
  OAI221_X1 U1765 ( .B1(n2652), .B2(n1027), .C1(n2569), .C2(n1022), .A(n1650), 
        .ZN(n1651) );
  INV_X1 U1766 ( .A(n1651), .ZN(n1861) );
  AOI22_X1 U1767 ( .A1(n1088), .A2(n2440), .B1(n1109), .B2(n2443), .ZN(n1653)
         );
  OAI221_X1 U1768 ( .B1(n1027), .B2(n2577), .C1(n2566), .C2(n1138), .A(n1653), 
        .ZN(n1857) );
  AOI22_X1 U1769 ( .A1(n1183), .A2(n2400), .B1(n1149), .B2(n2401), .ZN(n1655)
         );
  OAI221_X1 U1770 ( .B1(n2651), .B2(n1027), .C1(n2653), .C2(n1138), .A(n1657), 
        .ZN(n1855) );
  OAI221_X1 U1771 ( .B1(n1730), .B2(n1069), .C1(n1861), .C2(n1870), .A(n1659), 
        .ZN(n1814) );
  INV_X1 U1772 ( .A(n1814), .ZN(n1664) );
  NAND4_X1 U1773 ( .A1(n1764), .A2(n1763), .A3(n1787), .A4(n1765), .ZN(n1662)
         );
  NAND4_X1 U1774 ( .A1(n1758), .A2(n1779), .A3(n1759), .A4(n1768), .ZN(n1661)
         );
  OAI21_X1 U1775 ( .B1(n1662), .B2(n1661), .A(n1660), .ZN(n1663) );
  INV_X1 U1776 ( .A(n1663), .ZN(n1677) );
  INV_X1 U1777 ( .A(n1152), .ZN(n1819) );
  AOI22_X1 U1778 ( .A1(n1183), .A2(n2436), .B1(n1149), .B2(n2589), .ZN(n1665)
         );
  AOI22_X1 U1779 ( .A1(n941), .A2(n2442), .B1(n1181), .B2(n2444), .ZN(n1667)
         );
  INV_X1 U1780 ( .A(n1668), .ZN(n1831) );
  INV_X1 U1781 ( .A(n1870), .ZN(n1858) );
  AOI22_X1 U1782 ( .A1(n1183), .A2(n2430), .B1(n1143), .B2(n2433), .ZN(n1670)
         );
  OAI221_X1 U1783 ( .B1(n2546), .B2(n1150), .C1(n2548), .C2(n1022), .A(n1670), 
        .ZN(n1729) );
  AOI22_X1 U1784 ( .A1(n2551), .A2(n933), .B1(n1186), .B2(n2573), .ZN(n1672)
         );
  OAI211_X1 U1785 ( .C1(n1699), .C2(n2429), .A(n1139), .B(n1672), .ZN(n1742)
         );
  INV_X1 U1786 ( .A(n1742), .ZN(n1703) );
  AOI22_X1 U1787 ( .A1(n1183), .A2(n2443), .B1(n1180), .B2(n2435), .ZN(n1674)
         );
  OAI221_X1 U1788 ( .B1(n2552), .B2(n1184), .C1(n2565), .C2(n1022), .A(n1674), 
        .ZN(n1829) );
  AOI222_X1 U1789 ( .A1(n1858), .A2(n1729), .B1(n1114), .B2(n1703), .C1(n920), 
        .C2(n1829), .ZN(n1675) );
  OAI221_X1 U1790 ( .B1(n969), .B2(n1868), .C1(n1831), .C2(n1750), .A(n1675), 
        .ZN(n1693) );
  NAND2_X1 U1791 ( .A1(n1819), .A2(n1693), .ZN(n1838) );
  NAND2_X1 U1792 ( .A1(n1839), .A2(n1838), .ZN(n1835) );
  INV_X1 U1793 ( .A(n1835), .ZN(n1756) );
  AOI222_X1 U1794 ( .A1(n1858), .A2(n1706), .B1(n1114), .B2(n900), .C1(n1071), 
        .C2(n1857), .ZN(n1676) );
  NAND2_X1 U1795 ( .A1(n1065), .A2(n1814), .ZN(n1791) );
  NAND2_X1 U1796 ( .A1(n1818), .A2(n974), .ZN(n1837) );
  INV_X1 U1797 ( .A(n973), .ZN(n1817) );
  NAND2_X1 U1798 ( .A1(n1817), .A2(n1043), .ZN(n1694) );
  AOI22_X1 U1799 ( .A1(n1183), .A2(n2439), .B1(n1180), .B2(n2428), .ZN(n1679)
         );
  AOI22_X1 U1801 ( .A1(n1183), .A2(n2589), .B1(n1180), .B2(n2439), .ZN(n1681)
         );
  OAI21_X1 U1802 ( .B1(n1737), .B2(n1712), .A(n923), .ZN(n1691) );
  AOI22_X1 U1803 ( .A1(n1183), .A2(n2433), .B1(n1143), .B2(n2432), .ZN(n1684)
         );
  OAI221_X1 U1804 ( .B1(n2627), .B2(n1150), .C1(n2572), .C2(n1022), .A(n1684), 
        .ZN(n1707) );
  OAI21_X1 U1805 ( .B1(n1685), .B2(n1707), .A(n1858), .ZN(n1690) );
  OAI21_X1 U1808 ( .B1(n1000), .B2(n1822), .A(n920), .ZN(n1689) );
  NAND3_X1 U1809 ( .A1(n1691), .A2(n1690), .A3(n1689), .ZN(n1692) );
  MUX2_X1 U1810 ( .A(n2429), .B(n2427), .S(n919), .Z(n1698) );
  NAND2_X1 U1811 ( .A1(n1699), .A2(n1698), .ZN(n1743) );
  INV_X1 U1812 ( .A(n1743), .ZN(n1753) );
  AOI22_X1 U1813 ( .A1(n941), .A2(n2444), .B1(n1181), .B2(n2437), .ZN(n1701)
         );
  OAI221_X1 U1814 ( .B1(n2568), .B2(n1184), .C1(n2626), .C2(n1022), .A(n1701), 
        .ZN(n1702) );
  INV_X1 U1815 ( .A(n1702), .ZN(n1824) );
  NAND3_X1 U1816 ( .A1(n1080), .A2(n1019), .A3(n1824), .ZN(n1705) );
  NOR3_X1 U1817 ( .A1(n1705), .A2(n1704), .A3(n1703), .ZN(n1751) );
  INV_X1 U1818 ( .A(n1706), .ZN(n1862) );
  INV_X1 U1819 ( .A(n1707), .ZN(n1825) );
  INV_X1 U1820 ( .A(n1729), .ZN(n1832) );
  NAND4_X1 U1821 ( .A1(n1862), .A2(n1708), .A3(n1825), .A4(n1832), .ZN(n1718)
         );
  NAND4_X1 U1822 ( .A1(n1019), .A2(n1709), .A3(n1743), .A4(n1742), .ZN(n1717)
         );
  INV_X1 U1823 ( .A(n1857), .ZN(n1711) );
  INV_X1 U1824 ( .A(n1829), .ZN(n1710) );
  INV_X1 U1825 ( .A(n1822), .ZN(n1813) );
  NAND4_X1 U1827 ( .A1(n965), .A2(n1713), .A3(n970), .A4(n969), .ZN(n1715) );
  MUX2_X1 U1829 ( .A(n900), .B(n918), .S(n1719), .Z(n1722) );
  NAND2_X1 U1830 ( .A1(n1723), .A2(n1722), .ZN(n1854) );
  NOR2_X1 U1831 ( .A1(n847), .A2(n1725), .ZN(n1734) );
  AOI22_X1 U1832 ( .A1(n969), .A2(n1726), .B1(n1742), .B2(n1725), .ZN(n1727)
         );
  OAI211_X1 U1833 ( .C1(n1056), .C2(n1729), .A(n1727), .B(n1728), .ZN(n1800)
         );
  INV_X1 U1834 ( .A(n1800), .ZN(n1732) );
  INV_X1 U1835 ( .A(n1011), .ZN(n1731) );
  AOI211_X1 U1836 ( .C1(n1734), .C2(n1733), .A(n1732), .B(n1731), .ZN(n1735)
         );
  NAND3_X1 U1837 ( .A1(n1736), .A2(n1854), .A3(n1735), .ZN(n1747) );
  OAI222_X1 U1838 ( .A1(n1740), .A2(n1743), .B1(n1825), .B2(n1056), .C1(n970), 
        .C2(n1744), .ZN(n1810) );
  INV_X1 U1839 ( .A(n1737), .ZN(n1741) );
  OAI222_X1 U1840 ( .A1(n1741), .A2(n1744), .B1(n1740), .B2(n1739), .C1(n1738), 
        .C2(n1056), .ZN(n1865) );
  OAI22_X1 U1841 ( .A1(n1744), .A2(n1742), .B1(n969), .B2(n1056), .ZN(n1828)
         );
  OAI22_X1 U1842 ( .A1(n970), .A2(n1056), .B1(n1744), .B2(n1743), .ZN(n1821)
         );
  INV_X1 U1843 ( .A(n1818), .ZN(n1748) );
  OAI222_X1 U1844 ( .A1(n1751), .A2(n1750), .B1(n1749), .B2(n1864), .C1(n1043), 
        .C2(n1748), .ZN(n1752) );
  AOI211_X1 U1845 ( .C1(n1753), .C2(n1018), .A(n2390), .B(n1752), .ZN(n1754)
         );
  NAND3_X1 U1846 ( .A1(n1756), .A2(n1837), .A3(n1120), .ZN(n1971) );
  INV_X1 U1847 ( .A(n1971), .ZN(n1913) );
  AOI22_X1 U1848 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N342), .A2(n929), .B1(n845), .B2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_9_), .ZN(n1789) );
  NAND2_X1 U1849 ( .A1(n1112), .A2(n1768), .ZN(n1770) );
  INV_X1 U1850 ( .A(n1770), .ZN(n1760) );
  XOR2_X1 U1851 ( .A(n1763), .B(n1110), .Z(n1762) );
  AOI22_X1 U1852 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N338), .A2(n1013), .B1(n1783), .B2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_5_), .ZN(n1761) );
  OAI21_X1 U1853 ( .B1(n1886), .B2(n1762), .A(n1761), .ZN(n1980) );
  AOI221_X1 U1854 ( .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N340), .B2(n1013), .C1(n843), .C2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_7_), .A(n1766), .ZN(n1899) );
  INV_X1 U1855 ( .A(n1899), .ZN(n1979) );
  XOR2_X1 U1856 ( .A(n1768), .B(n1112), .Z(n1769) );
  NAND2_X1 U1857 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N336), .A2(n841), .ZN(n1767) );
  AOI21_X1 U1858 ( .B1(n1770), .B2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_4_), .A(n1110), .ZN(n1772) );
  AOI22_X1 U1859 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N337), .A2(n1013), .B1(n843), .B2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_4_), .ZN(n1771) );
  OAI21_X1 U1860 ( .B1(n1886), .B2(n1772), .A(n1771), .ZN(n1981) );
  NAND4_X1 U1861 ( .A1(n1979), .A2(n1982), .A3(n1980), .A4(n1981), .ZN(n1786)
         );
  NAND2_X1 U1862 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N333), .A2(n1013), .ZN(n1792) );
  OAI21_X1 U1863 ( .B1(n1790), .B2(n1001), .A(n1792), .ZN(n1782) );
  AOI21_X1 U1864 ( .B1(n1773), .B2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_6_), .A(n1111), .ZN(n1775) );
  AOI22_X1 U1865 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N339), .A2(n841), .B1(n1783), .B2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_6_), .ZN(n1774) );
  OAI21_X1 U1866 ( .B1(n1152), .B2(n1775), .A(n1774), .ZN(n1976) );
  AOI21_X1 U1867 ( .B1(n1776), .B2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_2_), .A(n1112), .ZN(n1778) );
  AOI22_X1 U1868 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N335), .A2(n1013), .B1(n1783), .B2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_2_), .ZN(n1777) );
  OAI21_X1 U1869 ( .B1(n1778), .B2(n1152), .A(n1777), .ZN(n1889) );
  XOR2_X1 U1870 ( .A(n1779), .B(n1790), .Z(n1781) );
  AOI22_X1 U1871 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N334), .A2(n841), .B1(n843), .B2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_1_), .ZN(n1780) );
  OAI21_X1 U1872 ( .B1(n1781), .B2(n1886), .A(n1780), .ZN(n1896) );
  NAND4_X1 U1873 ( .A1(n1896), .A2(n1889), .A3(n1976), .A4(n1782), .ZN(n1785)
         );
  AOI22_X1 U1874 ( .A1(n845), .A2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_8_), .B1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N341), .B2(n1013), .ZN(n1784) );
  OAI221_X1 U1875 ( .B1(n1787), .B2(n1152), .C1(n1786), .C2(n1785), .A(n1784), 
        .ZN(n1788) );
  MUX2_X1 U1876 ( .A(n1001), .B(n1152), .S(n1790), .Z(n1793) );
  NAND2_X1 U1877 ( .A1(n1793), .A2(n1792), .ZN(n1978) );
  AOI22_X1 U1878 ( .A1(n941), .A2(n2401), .B1(n1181), .B2(n2399), .ZN(n1795)
         );
  OAI221_X1 U1879 ( .B1(n2655), .B2(n1150), .C1(n2651), .C2(n1139), .A(n1795), 
        .ZN(n1798) );
  AOI22_X1 U1880 ( .A1(n941), .A2(n2398), .B1(n1181), .B2(n2395), .ZN(n1797)
         );
  OAI221_X1 U1881 ( .B1(n2654), .B2(n1150), .C1(n2652), .C2(n1139), .A(n1797), 
        .ZN(n1827) );
  AOI222_X1 U1882 ( .A1(n923), .A2(n1829), .B1(n925), .B2(n1798), .C1(n920), 
        .C2(n1827), .ZN(n1799) );
  OAI221_X1 U1883 ( .B1(n1069), .B2(n1800), .C1(n1831), .C2(n1870), .A(n1799), 
        .ZN(n1878) );
  INV_X1 U1884 ( .A(n1878), .ZN(n1816) );
  AOI22_X1 U1885 ( .A1(n1183), .A2(n2395), .B1(n1181), .B2(n2394), .ZN(n1804)
         );
  AOI22_X1 U1886 ( .A1(n941), .A2(n2399), .B1(n1181), .B2(n2397), .ZN(n1807)
         );
  OAI221_X1 U1887 ( .B1(n2657), .B2(n1184), .C1(n2654), .C2(n1022), .A(n1807), 
        .ZN(n1811) );
  AOI222_X1 U1888 ( .A1(n920), .A2(n1820), .B1(n925), .B2(n1811), .C1(n1810), 
        .C2(n1864), .ZN(n1812) );
  OAI221_X1 U1889 ( .B1(n1813), .B2(n1868), .C1(n1824), .C2(n1870), .A(n1812), 
        .ZN(n1883) );
  AOI22_X1 U1890 ( .A1(n1819), .A2(n1883), .B1(n1076), .B2(n929), .ZN(n1815)
         );
  OAI211_X1 U1891 ( .C1(n1817), .C2(n1816), .A(n1045), .B(n1815), .ZN(n1966)
         );
  INV_X1 U1892 ( .A(n1966), .ZN(n1941) );
  NAND2_X1 U1893 ( .A1(n1819), .A2(n1818), .ZN(n1841) );
  AOI222_X1 U1894 ( .A1(n1858), .A2(n1822), .B1(n1821), .B2(n1864), .C1(n925), 
        .C2(n1820), .ZN(n1823) );
  OAI221_X1 U1895 ( .B1(n1825), .B2(n1868), .C1(n1824), .C2(n1860), .A(n1823), 
        .ZN(n1874) );
  NAND2_X1 U1896 ( .A1(n1874), .A2(n929), .ZN(n1840) );
  NAND2_X1 U1897 ( .A1(n1826), .A2(n974), .ZN(n1842) );
  NAND4_X1 U1898 ( .A1(n1841), .A2(n1898), .A3(n1840), .A4(n1842), .ZN(n1970)
         );
  INV_X1 U1899 ( .A(n1826), .ZN(n1834) );
  AOI222_X1 U1900 ( .A1(n1858), .A2(n1829), .B1(n1828), .B2(n1864), .C1(n925), 
        .C2(n1827), .ZN(n1830) );
  OAI221_X1 U1901 ( .B1(n1832), .B2(n1868), .C1(n1831), .C2(n1860), .A(n1830), 
        .ZN(n1875) );
  AOI22_X1 U1902 ( .A1(n1874), .A2(n846), .B1(n1875), .B2(n929), .ZN(n1833) );
  OAI211_X1 U1903 ( .C1(n1834), .C2(n1064), .A(n1045), .B(n1833), .ZN(n1969)
         );
  INV_X1 U1904 ( .A(n1837), .ZN(n1836) );
  NOR4_X1 U1905 ( .A1(n1836), .A2(n1835), .A3(n2391), .A4(n2392), .ZN(n1853)
         );
  NAND2_X1 U1906 ( .A1(n1838), .A2(n1837), .ZN(n1844) );
  INV_X1 U1907 ( .A(n1844), .ZN(n1848) );
  INV_X1 U1908 ( .A(n1839), .ZN(n1845) );
  NOR2_X1 U1909 ( .A1(n2391), .A2(n1845), .ZN(n1847) );
  NAND4_X1 U1910 ( .A1(n1842), .A2(n1841), .A3(n1840), .A4(n2603), .ZN(n1843)
         );
  OAI21_X1 U1911 ( .B1(n1845), .B2(n1844), .A(n1843), .ZN(n1846) );
  XOR2_X1 U1912 ( .A(n2389), .B(n2392), .Z(n1850) );
  INV_X1 U1915 ( .A(n1875), .ZN(n1873) );
  INV_X1 U1916 ( .A(n1854), .ZN(n1856) );
  AOI222_X1 U1917 ( .A1(n1858), .A2(n1857), .B1(n1856), .B2(n1864), .C1(n925), 
        .C2(n1855), .ZN(n1859) );
  AOI222_X1 U1918 ( .A1(n920), .A2(n994), .B1(n1865), .B2(n1864), .C1(n925), 
        .C2(n912), .ZN(n1867) );
  OAI221_X1 U1919 ( .B1(n1080), .B2(n1870), .C1(n1869), .C2(n1868), .A(n1867), 
        .ZN(n1884) );
  AOI22_X1 U1920 ( .A1(n1881), .A2(n974), .B1(n1884), .B2(n929), .ZN(n1872) );
  OAI211_X1 U1921 ( .C1(n1873), .C2(n1064), .A(n852), .B(n1872), .ZN(n1928) );
  INV_X1 U1922 ( .A(n1874), .ZN(n1877) );
  AOI22_X1 U1923 ( .A1(n1875), .A2(n846), .B1(n1881), .B2(n1013), .ZN(n1876)
         );
  OAI211_X1 U1924 ( .C1(n1877), .C2(n1064), .A(n852), .B(n1876), .ZN(n1893) );
  INV_X1 U1925 ( .A(n1884), .ZN(n1880) );
  AOI22_X1 U1926 ( .A1(n1883), .A2(n846), .B1(n1878), .B2(n841), .ZN(n1879) );
  OAI211_X1 U1927 ( .C1(n1880), .C2(n1064), .A(n852), .B(n1879), .ZN(n1967) );
  INV_X1 U1928 ( .A(n1881), .ZN(n1887) );
  AOI22_X1 U1929 ( .A1(n1884), .A2(n974), .B1(n1883), .B2(n929), .ZN(n1885) );
  OAI211_X1 U1930 ( .C1(n1887), .C2(n1064), .A(n852), .B(n1885), .ZN(n1968) );
  INV_X1 U1931 ( .A(n1010), .ZN(n1888) );
  NAND2_X1 U1932 ( .A1(n1888), .A2(n1898), .ZN(n1900) );
  INV_X1 U1933 ( .A(n939), .ZN(n1985) );
  NAND2_X1 U1934 ( .A1(n1985), .A2(n1898), .ZN(n1901) );
  INV_X1 U1935 ( .A(n1901), .ZN(n1905) );
  INV_X1 U1936 ( .A(n1981), .ZN(n1890) );
  NAND2_X1 U1937 ( .A1(n1890), .A2(n1898), .ZN(n1903) );
  INV_X1 U1938 ( .A(n1903), .ZN(n1907) );
  INV_X1 U1939 ( .A(n1982), .ZN(n1891) );
  NAND2_X1 U1940 ( .A1(n1891), .A2(n1045), .ZN(n1902) );
  INV_X1 U1941 ( .A(n1980), .ZN(n1892) );
  NOR4_X1 U1942 ( .A1(n1905), .A2(n1907), .A3(n917), .A4(n1108), .ZN(n1897) );
  NAND4_X1 U1943 ( .A1(n1928), .A2(n1978), .A3(n833), .A4(n1967), .ZN(n1894)
         );
  INV_X1 U1944 ( .A(n1968), .ZN(n1934) );
  INV_X1 U1945 ( .A(n1893), .ZN(n1974) );
  NOR4_X1 U1946 ( .A1(n1894), .A2(n1050), .A3(n1974), .A4(n1941), .ZN(n1895)
         );
  INV_X1 U1947 ( .A(n1896), .ZN(n1986) );
  NAND2_X1 U1948 ( .A1(n1986), .A2(n833), .ZN(n1904) );
  NAND2_X1 U1949 ( .A1(n1004), .A2(n981), .ZN(n1908) );
  XOR2_X1 U1950 ( .A(n1906), .B(n917), .Z(n1915) );
  NAND4_X1 U1951 ( .A1(n1915), .A2(n1914), .A3(n1916), .A4(n1919), .ZN(n1909)
         );
  NOR3_X1 U1952 ( .A1(n1910), .A2(n1909), .A3(n1096), .ZN(n1912) );
  INV_X1 U1953 ( .A(n1992), .ZN(n1911) );
  OAI21_X1 U1954 ( .B1(n1912), .B2(n983), .A(n1911), .ZN(n1920) );
  INV_X1 U1955 ( .A(n936), .ZN(n1947) );
  INV_X1 U1956 ( .A(n1917), .ZN(n1953) );
  INV_X1 U1957 ( .A(n1918), .ZN(n1955) );
  INV_X1 U1958 ( .A(n937), .ZN(status_o_OF_) );
  INV_X1 U1959 ( .A(n1970), .ZN(n1924) );
  XOR2_X1 U1960 ( .A(n1922), .B(n1924), .Z(n1921) );
  NOR2_X1 U1961 ( .A1(n1921), .A2(n1992), .ZN(result_o[0]) );
  INV_X1 U1962 ( .A(n1922), .ZN(n1923) );
  NOR2_X1 U1963 ( .A1(n1924), .A2(n1923), .ZN(n1925) );
  NOR2_X1 U1964 ( .A1(n1926), .A2(n1992), .ZN(result_o[1]) );
  XOR2_X1 U1965 ( .A(n1070), .B(n1012), .Z(n1927) );
  NOR2_X1 U1966 ( .A1(n1927), .A2(n1992), .ZN(result_o[2]) );
  INV_X1 U1967 ( .A(n954), .ZN(n1975) );
  NOR2_X1 U1968 ( .A1(n1070), .A2(n1929), .ZN(n1930) );
  XOR2_X1 U1969 ( .A(n1975), .B(n1930), .Z(n1931) );
  NOR2_X1 U1970 ( .A1(n1931), .A2(n1992), .ZN(result_o[3]) );
  XOR2_X1 U1971 ( .A(n1934), .B(n1055), .Z(n1932) );
  NOR2_X1 U1972 ( .A1(n1932), .A2(n1992), .ZN(result_o[4]) );
  NOR2_X1 U1973 ( .A1(n1934), .A2(n1933), .ZN(n1935) );
  NOR2_X1 U1974 ( .A1(n1936), .A2(n1992), .ZN(result_o[5]) );
  INV_X1 U1975 ( .A(n1937), .ZN(n1939) );
  NAND2_X1 U1976 ( .A1(n1939), .A2(n1938), .ZN(n1959) );
  MUX2_X1 U1977 ( .A(n2387), .B(n1959), .S(n1961), .Z(n2030) );
  OAI22_X1 U1978 ( .A1(n1943), .A2(n1992), .B1(n1998), .B2(n2633), .ZN(
        result_o[6]) );
  OAI22_X1 U1980 ( .A1(n1945), .A2(n1992), .B1(n1998), .B2(n2560), .ZN(
        result_o[7]) );
  OAI22_X1 U1982 ( .A1(n1947), .A2(n1992), .B1(n1998), .B2(n2559), .ZN(
        result_o[8]) );
  OAI22_X1 U1984 ( .A1(n934), .A2(n1992), .B1(n1998), .B2(n2558), .ZN(
        result_o[9]) );
  OAI22_X1 U1986 ( .A1(n1029), .A2(n1992), .B1(n1998), .B2(n2557), .ZN(
        result_o[10]) );
  OAI22_X1 U1988 ( .A1(n909), .A2(n1992), .B1(n1998), .B2(n2556), .ZN(
        result_o[11]) );
  OAI22_X1 U1990 ( .A1(n1096), .A2(n1992), .B1(n1998), .B2(n2555), .ZN(
        result_o[12]) );
  OAI22_X1 U1992 ( .A1(n1953), .A2(n1992), .B1(n1998), .B2(n2554), .ZN(
        result_o[13]) );
  OAI22_X1 U1994 ( .A1(n1955), .A2(n1992), .B1(n1998), .B2(n2553), .ZN(
        result_o[14]) );
  MUX2_X1 U1995 ( .A(n1958), .B(n1957), .S(n2608), .Z(n1960) );
  NOR2_X1 U1996 ( .A1(n1960), .A2(n1959), .ZN(n1962) );
  MUX2_X1 U1997 ( .A(n2386), .B(n1962), .S(n1961), .Z(n1963) );
  NAND3_X1 U1998 ( .A1(n2391), .A2(n2604), .A3(n2602), .ZN(n1990) );
  NOR3_X1 U1999 ( .A1(n1054), .A2(n1968), .A3(n1966), .ZN(n1973) );
  NOR3_X1 U2000 ( .A1(n1971), .A2(n1970), .A3(n1969), .ZN(n1972) );
  NAND4_X1 U2001 ( .A1(n1975), .A2(n1070), .A3(n1973), .A4(n1972), .ZN(n1988)
         );
  NOR3_X1 U2002 ( .A1(n1978), .A2(n2605), .A3(n1976), .ZN(n1984) );
  NOR4_X1 U2003 ( .A1(n1979), .A2(n1981), .A3(n1980), .A4(n940), .ZN(n1983) );
  NAND4_X1 U2004 ( .A1(n1986), .A2(n1985), .A3(n1984), .A4(n1983), .ZN(n1987)
         );
  NOR2_X1 U2005 ( .A1(n1988), .A2(n1987), .ZN(n1989) );
  MUX2_X1 U2006 ( .A(n2606), .B(n1990), .S(n1989), .Z(n1993) );
  OAI22_X1 U2007 ( .A1(n1993), .A2(n1992), .B1(n2634), .B2(n1998), .ZN(
        result_o[15]) );
  NOR3_X1 U2008 ( .A1(n1997), .A2(N32), .A3(N31), .ZN(N119) );
  AND2_X1 U2009 ( .A1(out_valid_o), .A2(n2384), .ZN(tag_o) );
  NOR2_X1 U2010 ( .A1(n2609), .A2(n1998), .ZN(status_o_NV_) );
  MUX2_X1 U2011 ( .A(n2001), .B(n2385), .S(n1999), .Z(n2002) );
  MUX2_X1 U2012 ( .A(n2382), .B(n2384), .S(n1999), .Z(n2024) );
  MUX2_X1 U2013 ( .A(op_mod_i), .B(n2383), .S(n2000), .Z(n2080) );
  MUX2_X1 U2014 ( .A(tag_i), .B(n2382), .S(n2000), .Z(n2023) );
  MUX2_X1 U2015 ( .A(rnd_mode_i[0]), .B(n2381), .S(n2000), .Z(n2027) );
  MUX2_X1 U2016 ( .A(rnd_mode_i[1]), .B(n2380), .S(n2000), .Z(n2025) );
  MUX2_X1 U2017 ( .A(rnd_mode_i[2]), .B(n2379), .S(n2000), .Z(n2029) );
  MUX2_X1 U2018 ( .A(operands_i[15]), .B(n2378), .S(n2000), .Z(n2081) );
  MUX2_X1 U2019 ( .A(operands_i[47]), .B(n2377), .S(n2000), .Z(n2079) );
  NOR4_X1 U2020 ( .A1(op_i[2]), .A2(op_i[3]), .A3(n2003), .A4(n2006), .ZN(
        opgrp_in_ready_0_) );
  NAND2_X1 U2021 ( .A1(dst_fmt_i[2]), .A2(in_valid_i), .ZN(n2006) );
  AND2_X1 U2022 ( .A1(n2503), .A2(n2004), .ZN(n2003) );
  AND2_X1 U2023 ( .A1(N119), .A2(in_valid_i), .ZN(in_ready_o) );
  XOR2_X1 U2024 ( .A(n2383), .B(n2377), .Z(n2007) );
  OAI211_X1 U2025 ( .C1(n2008), .C2(n2009), .A(n2601), .B(n2640), .ZN(busy_o)
         );
  NAND3_X1 U2026 ( .A1(dst_fmt_i[2]), .A2(n2010), .A3(in_valid_i), .ZN(n2009)
         );
  INV_X1 U2027 ( .A(dst_fmt_i[0]), .ZN(n2010) );
  OR3_X1 U2028 ( .A1(op_i[2]), .A2(op_i[3]), .A3(dst_fmt_i[1]), .ZN(n2008) );
  INV_X1 U2029 ( .A(n2011), .ZN(N32) );
  AOI21_X1 U2030 ( .B1(op_i[1]), .B2(op_i[2]), .A(op_i[3]), .ZN(n2011) );
  MUX2_X1 U2031 ( .A(op_i[2]), .B(n2012), .S(op_i[1]), .Z(N31) );
  AOI21_X1 U2032 ( .B1(op_i[2]), .B2(op_i[0]), .A(n2013), .ZN(n2012) );
  INV_X1 U2033 ( .A(op_i[3]), .ZN(n2013) );
  DFFS_X1 MY_CLK_r_REG15_S2 ( .D(n962), .CK(clk_i), .SN(rst_ni), .Q(n2591) );
  DFFS_X1 MY_CLK_r_REG18_S2 ( .D(n2699), .CK(clk_i), .SN(rst_ni), .Q(n2590) );
  DFFR_X1 MY_CLK_r_REG13_S2 ( .D(n1167), .CK(clk_i), .RN(rst_ni), .Q(n2589), 
        .QN(n2595) );
  DFFR_X1 MY_CLK_r_REG121_S1 ( .D(n1249), .CK(clk_i), .RN(rst_ni), .Q(n2588)
         );
  DFFR_X1 MY_CLK_r_REG178_S1 ( .D(n2107), .CK(clk_i), .RN(rst_ni), .Q(n2587)
         );
  DFFR_X1 MY_CLK_r_REG94_S1 ( .D(n1337), .CK(clk_i), .RN(rst_ni), .Q(n2586) );
  DFFR_X1 MY_CLK_r_REG167_S1 ( .D(n2103), .CK(clk_i), .RN(rst_ni), .Q(n2585)
         );
  DFFR_X1 MY_CLK_r_REG170_S1 ( .D(n2105), .CK(clk_i), .RN(rst_ni), .Q(n2584)
         );
  DFFR_X1 MY_CLK_r_REG174_S1 ( .D(n2109), .CK(clk_i), .RN(rst_ni), .Q(n2583)
         );
  DFFR_X1 MY_CLK_r_REG181_S1 ( .D(n2111), .CK(clk_i), .RN(rst_ni), .Q(n2582)
         );
  DFFS_X1 MY_CLK_r_REG110_S1 ( .D(n1319), .CK(clk_i), .SN(rst_ni), .Q(n2581)
         );
  DFFS_X1 MY_CLK_r_REG188_S2 ( .D(n1603), .CK(clk_i), .SN(rst_ni), .Q(n2580)
         );
  DFFR_X1 MY_CLK_r_REG95_S1 ( .D(n1572), .CK(clk_i), .RN(rst_ni), .Q(n2579) );
  DFFS_X1 MY_CLK_r_REG51_S2 ( .D(n716), .CK(clk_i), .SN(rst_ni), .Q(n2578) );
  DFFS_X1 MY_CLK_r_REG59_S2 ( .D(n728), .CK(clk_i), .SN(rst_ni), .Q(n2577) );
  DFFS_X1 MY_CLK_r_REG243_S1 ( .D(n1278), .CK(clk_i), .SN(rst_ni), .Q(n2576)
         );
  DFFS_X1 MY_CLK_r_REG42_S2 ( .D(n556), .CK(clk_i), .SN(rst_ni), .Q(n2575) );
  DFFS_X1 MY_CLK_r_REG41_S2 ( .D(n712), .CK(clk_i), .SN(rst_ni), .Q(n2574) );
  DFFS_X1 MY_CLK_r_REG23_S2 ( .D(n714), .CK(clk_i), .SN(rst_ni), .Q(n2573) );
  DFFS_X1 MY_CLK_r_REG35_S2 ( .D(n719), .CK(clk_i), .SN(rst_ni), .Q(n2572) );
  DFFS_X1 MY_CLK_r_REG55_S2 ( .D(n721), .CK(clk_i), .SN(rst_ni), .Q(n2571) );
  DFFS_X1 MY_CLK_r_REG49_S2 ( .D(n722), .CK(clk_i), .SN(rst_ni), .Q(n2570) );
  DFFS_X1 MY_CLK_r_REG31_S2 ( .D(n729), .CK(clk_i), .SN(rst_ni), .Q(n2569) );
  DFFS_X1 MY_CLK_r_REG47_S2 ( .D(n730), .CK(clk_i), .SN(rst_ni), .Q(n2568) );
  DFFS_X1 MY_CLK_r_REG25_S2 ( .D(n731), .CK(clk_i), .SN(rst_ni), .Q(n2567) );
  DFFS_X1 MY_CLK_r_REG37_S2 ( .D(n725), .CK(clk_i), .SN(rst_ni), .Q(n2566) );
  DFFS_X1 MY_CLK_r_REG29_S2 ( .D(n724), .CK(clk_i), .SN(rst_ni), .Q(n2565) );
  DFFS_X1 MY_CLK_r_REG172_S2 ( .D(n1523), .CK(clk_i), .SN(rst_ni), .Q(n2564)
         );
  DFFS_X1 MY_CLK_r_REG138_S1 ( .D(n1350), .CK(clk_i), .SN(rst_ni), .Q(n2563)
         );
  DFFS_X1 MY_CLK_r_REG136_S1 ( .D(n1346), .CK(clk_i), .SN(rst_ni), .Q(n2562)
         );
  DFFS_X1 MY_CLK_r_REG134_S1 ( .D(n1343), .CK(clk_i), .SN(rst_ni), .Q(n2561)
         );
  DFFS_X1 MY_CLK_r_REG255_S2 ( .D(n2698), .CK(clk_i), .SN(rst_ni), .Q(n2560)
         );
  DFFS_X1 MY_CLK_r_REG254_S2 ( .D(n2697), .CK(clk_i), .SN(rst_ni), .Q(n2559)
         );
  DFFS_X1 MY_CLK_r_REG253_S2 ( .D(n2696), .CK(clk_i), .SN(rst_ni), .Q(n2558)
         );
  DFFS_X1 MY_CLK_r_REG252_S2 ( .D(n2695), .CK(clk_i), .SN(rst_ni), .Q(n2557)
         );
  DFFS_X1 MY_CLK_r_REG251_S2 ( .D(n2694), .CK(clk_i), .SN(rst_ni), .Q(n2556)
         );
  DFFS_X1 MY_CLK_r_REG250_S2 ( .D(n2693), .CK(clk_i), .SN(rst_ni), .Q(n2555)
         );
  DFFS_X1 MY_CLK_r_REG249_S2 ( .D(n2692), .CK(clk_i), .SN(rst_ni), .Q(n2554)
         );
  DFFS_X1 MY_CLK_r_REG248_S2 ( .D(n2691), .CK(clk_i), .SN(rst_ni), .Q(n2553)
         );
  DFFS_X1 MY_CLK_r_REG45_S2 ( .D(n727), .CK(clk_i), .SN(rst_ni), .Q(n2552) );
  DFFS_X1 MY_CLK_r_REG27_S2 ( .D(n713), .CK(clk_i), .SN(rst_ni), .Q(n2551) );
  DFFS_X1 MY_CLK_r_REG14_S2 ( .D(n717), .CK(clk_i), .SN(rst_ni), .Q(n2550) );
  DFFS_X1 MY_CLK_r_REG63_S2 ( .D(n718), .CK(clk_i), .SN(rst_ni), .Q(n2549) );
  DFFS_X1 MY_CLK_r_REG33_S2 ( .D(n720), .CK(clk_i), .SN(rst_ni), .Q(n2548) );
  DFFS_X1 MY_CLK_r_REG57_S2 ( .D(n726), .CK(clk_i), .SN(rst_ni), .Q(n2547) );
  DFFS_X1 MY_CLK_r_REG53_S2 ( .D(n723), .CK(clk_i), .SN(rst_ni), .Q(n2546) );
  DFFS_X1 MY_CLK_r_REG241_S1 ( .D(n884), .CK(clk_i), .SN(rst_ni), .Q(n2545) );
  DFFS_X1 MY_CLK_r_REG176_S2 ( .D(n875), .CK(clk_i), .SN(rst_ni), .Q(n2544) );
  DFFS_X1 MY_CLK_r_REG242_S1 ( .D(n882), .CK(clk_i), .SN(rst_ni), .Q(n2543) );
  DFFS_X1 MY_CLK_r_REG132_S1 ( .D(n1137), .CK(clk_i), .SN(rst_ni), .Q(n2542)
         );
  DFFR_X1 MY_CLK_r_REG88_S1 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[8]), .CK(clk_i), .RN(rst_ni), .Q(n2541), .QN(n2659) );
  DFFS_X1 MY_CLK_r_REG91_S1 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[7]), .CK(clk_i), .SN(rst_ni), .Q(n2540), .QN(n2621) );
  DFFR_X1 MY_CLK_r_REG109_S1 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[6]), .CK(clk_i), .RN(rst_ni), .Q(n2539) );
  DFFR_X1 MY_CLK_r_REG107_S1 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[5]), .CK(clk_i), .RN(rst_ni), .Q(n2538) );
  DFFR_X1 MY_CLK_r_REG103_S1 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[4]), .CK(clk_i), .RN(rst_ni), .Q(n2537) );
  DFFR_X1 MY_CLK_r_REG100_S1 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[3]), .CK(clk_i), .RN(rst_ni), .Q(n2536), .QN(n2618) );
  DFFR_X1 MY_CLK_r_REG112_S1 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N154), .CK(clk_i), .RN(rst_ni), .Q(n2535), .QN(n2647) );
  DFFR_X1 MY_CLK_r_REG98_S1 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[1]), .CK(clk_i), .RN(rst_ni), .Q(n2534), .QN(n2645) );
  DFFR_X1 MY_CLK_r_REG96_S1 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[0]), .CK(clk_i), .RN(rst_ni), .Q(n2533), .QN(n2649) );
  DFFR_X1 MY_CLK_r_REG8_S2 ( .D(n1520), .CK(clk_i), .RN(rst_ni), .Q(n2532) );
  DFFS_X1 MY_CLK_r_REG7_S2 ( .D(n1530), .CK(clk_i), .SN(rst_ni), .Q(n2531) );
  DFFS_X1 MY_CLK_r_REG6_S2 ( .D(n1086), .CK(clk_i), .SN(rst_ni), .Q(n2530) );
  DFFR_X1 MY_CLK_r_REG165_S2 ( .D(n1087), .CK(clk_i), .RN(rst_ni), .Q(n2529)
         );
  DFFS_X1 MY_CLK_r_REG118_S1 ( .D(n1564), .CK(clk_i), .SN(rst_ni), .Q(n2528)
         );
  DFFS_X1 MY_CLK_r_REG183_S2 ( .D(n1609), .CK(clk_i), .SN(rst_ni), .Q(n2527)
         );
  DFFR_X1 MY_CLK_r_REG4_S2 ( .D(n1123), .CK(clk_i), .RN(rst_ni), .Q(n2525) );
  DFFS_X1 MY_CLK_r_REG117_S1 ( .D(n1558), .CK(clk_i), .SN(rst_ni), .Q(n2524)
         );
  DFFS_X1 MY_CLK_r_REG116_S1 ( .D(n1552), .CK(clk_i), .SN(rst_ni), .Q(n2523)
         );
  DFFS_X1 MY_CLK_r_REG90_S1 ( .D(n1549), .CK(clk_i), .SN(rst_ni), .Q(n2522) );
  DFFS_X1 MY_CLK_r_REG120_S1 ( .D(n1290), .CK(clk_i), .SN(rst_ni), .Q(n2521), 
        .QN(n2638) );
  DFFS_X1 MY_CLK_r_REG245_S1 ( .D(n1363), .CK(clk_i), .SN(rst_ni), .Q(n2520), 
        .QN(n2607) );
  DFFS_X1 MY_CLK_r_REG177_S1 ( .D(n1557), .CK(clk_i), .SN(rst_ni), .Q(n2519)
         );
  DFFS_X1 MY_CLK_r_REG69_S1 ( .D(n1546), .CK(clk_i), .SN(rst_ni), .Q(n2518) );
  DFFS_X1 MY_CLK_r_REG115_S1 ( .D(n1555), .CK(clk_i), .SN(rst_ni), .Q(n2517)
         );
  DFFS_X1 MY_CLK_r_REG114_S1 ( .D(n1561), .CK(clk_i), .SN(rst_ni), .Q(n2516)
         );
  DFFS_X1 MY_CLK_r_REG119_S1 ( .D(n1567), .CK(clk_i), .SN(rst_ni), .Q(n2515)
         );
  DFFS_X1 MY_CLK_r_REG159_S1 ( .D(n2099), .CK(clk_i), .SN(rst_ni), .Q(n2514), 
        .QN(n2613) );
  DFFS_X1 MY_CLK_r_REG166_S1 ( .D(n1551), .CK(clk_i), .SN(rst_ni), .Q(n2513)
         );
  DFFS_X1 MY_CLK_r_REG169_S1 ( .D(n1554), .CK(clk_i), .SN(rst_ni), .Q(n2512)
         );
  DFFS_X1 MY_CLK_r_REG173_S1 ( .D(n1560), .CK(clk_i), .SN(rst_ni), .Q(n2511)
         );
  DFFS_X1 MY_CLK_r_REG180_S1 ( .D(n1563), .CK(clk_i), .SN(rst_ni), .Q(n2510)
         );
  DFFR_X1 MY_CLK_r_REG184_S1 ( .D(n2113), .CK(clk_i), .RN(rst_ni), .Q(n2509), 
        .QN(n2616) );
  DFFS_X1 MY_CLK_r_REG186_S1 ( .D(n2115), .CK(clk_i), .SN(rst_ni), .Q(n2508), 
        .QN(n2615) );
  DFFS_X1 MY_CLK_r_REG101_S1 ( .D(n1323), .CK(clk_i), .SN(rst_ni), .Q(n2507), 
        .QN(n2639) );
  DFFR_X1 MY_CLK_r_REG105_S1 ( .D(n1514), .CK(clk_i), .RN(rst_ni), .Q(n2506)
         );
  DFFR_X1 MY_CLK_r_REG3_S2 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N291), .CK(clk_i), .RN(rst_ni), .Q(n2505) );
  DFFS_X1 MY_CLK_r_REG16_S2 ( .D(n1608), .CK(clk_i), .SN(rst_ni), .Q(n2504) );
  DFFR_X1 MY_CLK_r_REG247_S1 ( .D(n2083), .CK(clk_i), .RN(rst_ni), .Q(n2503), 
        .QN(n2601) );
  DFFR_X1 MY_CLK_r_REG256_S2 ( .D(
        gen_operation_groups_0__i_opgroup_block_fmt_out_valid_4_), .CK(clk_i), 
        .RN(rst_ni), .Q(out_valid_o), .QN(n2640) );
  DFFR_X1 MY_CLK_r_REG9_S2 ( .D(n991), .CK(clk_i), .RN(rst_ni), .Q(n2501) );
  DFFR_X1 MY_CLK_r_REG231_S1 ( .D(n2062), .CK(clk_i), .RN(rst_ni), .Q(n2500)
         );
  DFFR_X1 MY_CLK_r_REG230_S1 ( .D(n2063), .CK(clk_i), .RN(rst_ni), .Q(n2499)
         );
  DFFR_X1 MY_CLK_r_REG229_S1 ( .D(n2064), .CK(clk_i), .RN(rst_ni), .Q(n2498)
         );
  DFFR_X1 MY_CLK_r_REG228_S1 ( .D(n2059), .CK(clk_i), .RN(rst_ni), .Q(n2497)
         );
  DFFR_X1 MY_CLK_r_REG227_S1 ( .D(n2061), .CK(clk_i), .RN(rst_ni), .Q(n2496)
         );
  DFFR_X1 MY_CLK_r_REG226_S1 ( .D(n2060), .CK(clk_i), .RN(rst_ni), .Q(n2495)
         );
  DFFR_X1 MY_CLK_r_REG225_S1 ( .D(n2065), .CK(clk_i), .RN(rst_ni), .Q(n2494)
         );
  DFFR_X1 MY_CLK_r_REG212_S1 ( .D(n2131), .CK(clk_i), .RN(rst_ni), .Q(n2493)
         );
  DFFR_X1 MY_CLK_r_REG209_S1 ( .D(n2130), .CK(clk_i), .RN(rst_ni), .Q(n2492)
         );
  DFFR_X1 MY_CLK_r_REG206_S1 ( .D(n2129), .CK(clk_i), .RN(rst_ni), .Q(n2491)
         );
  DFFR_X1 MY_CLK_r_REG203_S1 ( .D(n2128), .CK(clk_i), .RN(rst_ni), .Q(n2490)
         );
  DFFR_X1 MY_CLK_r_REG201_S1 ( .D(n2127), .CK(clk_i), .RN(rst_ni), .Q(n2489)
         );
  DFFR_X1 MY_CLK_r_REG199_S1 ( .D(n2126), .CK(clk_i), .RN(rst_ni), .Q(n2488)
         );
  DFFR_X1 MY_CLK_r_REG196_S1 ( .D(n2125), .CK(clk_i), .RN(rst_ni), .Q(n2487)
         );
  DFFR_X1 MY_CLK_r_REG246_S1 ( .D(n2078), .CK(clk_i), .RN(rst_ni), .Q(n2486), 
        .QN(n2641) );
  DFFR_X1 MY_CLK_r_REG244_S1 ( .D(n2082), .CK(clk_i), .RN(rst_ni), .Q(n2485)
         );
  DFFR_X1 MY_CLK_r_REG216_S1 ( .D(n2070), .CK(clk_i), .RN(rst_ni), .Q(n2484)
         );
  DFFR_X1 MY_CLK_r_REG218_S1 ( .D(n2071), .CK(clk_i), .RN(rst_ni), .Q(n2483)
         );
  DFFR_X1 MY_CLK_r_REG219_S1 ( .D(n2072), .CK(clk_i), .RN(rst_ni), .Q(n2482)
         );
  DFFR_X1 MY_CLK_r_REG220_S1 ( .D(n2073), .CK(clk_i), .RN(rst_ni), .Q(n2481)
         );
  DFFR_X1 MY_CLK_r_REG221_S1 ( .D(n2066), .CK(clk_i), .RN(rst_ni), .Q(n2480)
         );
  DFFR_X1 MY_CLK_r_REG222_S1 ( .D(n2067), .CK(clk_i), .RN(rst_ni), .Q(n2479)
         );
  DFFR_X1 MY_CLK_r_REG223_S1 ( .D(n2068), .CK(clk_i), .RN(rst_ni), .Q(n2478)
         );
  DFFR_X1 MY_CLK_r_REG224_S1 ( .D(n2069), .CK(clk_i), .RN(rst_ni), .Q(n2477)
         );
  DFFR_X1 MY_CLK_r_REG143_S1 ( .D(n2117), .CK(clk_i), .RN(rst_ni), .Q(n2476)
         );
  DFFR_X1 MY_CLK_r_REG189_S1 ( .D(n2118), .CK(clk_i), .RN(rst_ni), .Q(n2475)
         );
  DFFR_X1 MY_CLK_r_REG190_S1 ( .D(n2119), .CK(clk_i), .RN(rst_ni), .Q(n2474)
         );
  DFFR_X1 MY_CLK_r_REG191_S1 ( .D(n2120), .CK(clk_i), .RN(rst_ni), .Q(n2473)
         );
  DFFR_X1 MY_CLK_r_REG192_S1 ( .D(n2121), .CK(clk_i), .RN(rst_ni), .Q(n2472)
         );
  DFFR_X1 MY_CLK_r_REG193_S1 ( .D(n2122), .CK(clk_i), .RN(rst_ni), .Q(n2471)
         );
  DFFR_X1 MY_CLK_r_REG194_S1 ( .D(n2123), .CK(clk_i), .RN(rst_ni), .Q(n2470)
         );
  DFFR_X1 MY_CLK_r_REG195_S1 ( .D(n2124), .CK(clk_i), .RN(rst_ni), .Q(n2469)
         );
  DFFR_X1 MY_CLK_r_REG68_S1 ( .D(n2053), .CK(clk_i), .RN(rst_ni), .Q(n2468) );
  DFFR_X1 MY_CLK_r_REG124_S1 ( .D(n2052), .CK(clk_i), .RN(rst_ni), .Q(n2467)
         );
  DFFR_X1 MY_CLK_r_REG125_S1 ( .D(n2051), .CK(clk_i), .RN(rst_ni), .Q(n2466)
         );
  DFFR_X1 MY_CLK_r_REG126_S1 ( .D(n2050), .CK(clk_i), .RN(rst_ni), .Q(n2465)
         );
  DFFR_X1 MY_CLK_r_REG127_S1 ( .D(n2057), .CK(clk_i), .RN(rst_ni), .Q(n2464)
         );
  DFFR_X1 MY_CLK_r_REG128_S1 ( .D(n2056), .CK(clk_i), .RN(rst_ni), .Q(n2463)
         );
  DFFR_X1 MY_CLK_r_REG129_S1 ( .D(n2055), .CK(clk_i), .RN(rst_ni), .Q(n2462)
         );
  DFFR_X1 MY_CLK_r_REG130_S1 ( .D(n2054), .CK(clk_i), .RN(rst_ni), .Q(n2461)
         );
  DFFR_X1 MY_CLK_r_REG131_S1 ( .D(n2033), .CK(clk_i), .RN(rst_ni), .Q(n2460)
         );
  DFFR_X1 MY_CLK_r_REG133_S1 ( .D(n2034), .CK(clk_i), .RN(rst_ni), .Q(n2459)
         );
  DFFR_X1 MY_CLK_r_REG135_S1 ( .D(n2035), .CK(clk_i), .RN(rst_ni), .Q(n2458)
         );
  DFFR_X1 MY_CLK_r_REG137_S1 ( .D(n2036), .CK(clk_i), .RN(rst_ni), .Q(n2457)
         );
  DFFR_X1 MY_CLK_r_REG139_S1 ( .D(n2037), .CK(clk_i), .RN(rst_ni), .Q(n2456), 
        .QN(n2643) );
  DFFR_X1 MY_CLK_r_REG140_S1 ( .D(n2038), .CK(clk_i), .RN(rst_ni), .Q(n2455), 
        .QN(n2644) );
  DFFR_X1 MY_CLK_r_REG141_S1 ( .D(n2039), .CK(clk_i), .RN(rst_ni), .Q(n2454), 
        .QN(n2623) );
  DFFR_X1 MY_CLK_r_REG158_S1 ( .D(n1256), .CK(clk_i), .RN(rst_ni), .Q(n2453), 
        .QN(n2608) );
  DFFR_X1 MY_CLK_r_REG122_S2 ( .D(n2032), .CK(clk_i), .RN(rst_ni), .Q(n2452), 
        .QN(n2610) );
  DFFR_X1 MY_CLK_r_REG142_S1 ( .D(n2022), .CK(clk_i), .RN(rst_ni), .Q(n2451)
         );
  DFFS_X1 MY_CLK_r_REG217_S1 ( .D(n1263), .CK(clk_i), .SN(rst_ni), .Q(n2450)
         );
  DFFS_X1 MY_CLK_r_REG161_S1 ( .D(n2097), .CK(clk_i), .SN(rst_ni), .Q(n2449), 
        .QN(n2617) );
  DFFR_X1 MY_CLK_r_REG162_S2 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__9_), .CK(clk_i), .RN(rst_ni), .Q(n2448), .QN(n2624) );
  DFFR_X1 MY_CLK_r_REG179_S2 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__4_), .CK(clk_i), .RN(rst_ni), .Q(n2447) );
  DFFS_X1 MY_CLK_r_REG163_S1 ( .D(n2101), .CK(clk_i), .SN(rst_ni), .Q(n2446), 
        .QN(n2625) );
  DFFR_X1 MY_CLK_r_REG104_S1 ( .D(n1320), .CK(clk_i), .RN(rst_ni), .Q(n2445)
         );
  DFFR_X1 MY_CLK_r_REG30_S2 ( .D(n1700), .CK(clk_i), .RN(rst_ni), .Q(n2444) );
  DFFR_X1 MY_CLK_r_REG56_S2 ( .D(n1673), .CK(clk_i), .RN(rst_ni), .Q(n2443) );
  DFFR_X1 MY_CLK_r_REG46_S2 ( .D(n1666), .CK(clk_i), .RN(rst_ni), .Q(n2442) );
  DFFR_X1 MY_CLK_r_REG24_S2 ( .D(n1649), .CK(clk_i), .RN(rst_ni), .Q(n2441) );
  DFFR_X1 MY_CLK_r_REG44_S2 ( .D(n1652), .CK(clk_i), .RN(rst_ni), .Q(n2440), 
        .QN(n2626) );
  DFFR_X1 MY_CLK_r_REG50_S2 ( .D(n1680), .CK(clk_i), .RN(rst_ni), .Q(n2439) );
  DFFR_X1 MY_CLK_r_REG28_S2 ( .D(n1686), .CK(clk_i), .RN(rst_ni), .Q(n2438) );
  DFFR_X1 MY_CLK_r_REG58_S2 ( .D(n1035), .CK(clk_i), .RN(rst_ni), .Q(n2437) );
  DFFR_X1 MY_CLK_r_REG62_S2 ( .D(n1161), .CK(clk_i), .RN(rst_ni), .Q(n2436) );
  DFFR_X1 MY_CLK_r_REG36_S2 ( .D(n1162), .CK(clk_i), .RN(rst_ni), .Q(n2435), 
        .QN(n2620) );
  DFFR_X1 MY_CLK_r_REG34_S2 ( .D(n1645), .CK(clk_i), .RN(rst_ni), .Q(n2434) );
  DFFR_X1 MY_CLK_r_REG54_S2 ( .D(n1683), .CK(clk_i), .RN(rst_ni), .Q(n2433) );
  DFFR_X1 MY_CLK_r_REG32_S2 ( .D(n1682), .CK(clk_i), .RN(rst_ni), .Q(n2432) );
  DFFR_X1 MY_CLK_r_REG52_S2 ( .D(n1643), .CK(clk_i), .RN(rst_ni), .Q(n2431) );
  DFFR_X1 MY_CLK_r_REG48_S2 ( .D(n1669), .CK(clk_i), .RN(rst_ni), .Q(n2430), 
        .QN(n2627) );
  DFFR_X1 MY_CLK_r_REG40_S2 ( .D(n1697), .CK(clk_i), .RN(rst_ni), .Q(n2429) );
  DFFR_X1 MY_CLK_r_REG22_S2 ( .D(n1678), .CK(clk_i), .RN(rst_ni), .Q(n2428) );
  DFFR_X1 MY_CLK_r_REG26_S2 ( .D(n1696), .CK(clk_i), .RN(rst_ni), .Q(n2427) );
  DFFR_X1 MY_CLK_r_REG175_S2 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__3_), .CK(clk_i), .RN(rst_ni), .Q(n2426) );
  DFFR_X1 MY_CLK_r_REG182_S2 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__2_), .CK(clk_i), .RN(rst_ni), .Q(n2425) );
  DFFR_X1 MY_CLK_r_REG187_S2 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N309), .CK(clk_i), .RN(rst_ni), .Q(n2424) );
  DFFR_X1 MY_CLK_r_REG185_S2 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__1_), .CK(clk_i), .RN(rst_ni), .Q(n2423) );
  DFFR_X1 MY_CLK_r_REG171_S2 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__5_), .CK(clk_i), .RN(rst_ni), .Q(n2422) );
  DFFR_X1 MY_CLK_r_REG168_S2 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__6_), .CK(clk_i), .RN(rst_ni), .Q(n2421), .QN(n2612) );
  DFFR_X1 MY_CLK_r_REG164_S2 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__7_), .CK(clk_i), .RN(rst_ni), .Q(n2420), .QN(n2628) );
  DFFR_X1 MY_CLK_r_REG160_S2 ( .D(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__8_), .CK(clk_i), .RN(rst_ni), .Q(n2419), .QN(n2614) );
  DFFR_X1 MY_CLK_r_REG77_S2 ( .D(n1506), .CK(clk_i), .RN(rst_ni), .Q(n2418), 
        .QN(n2629) );
  DFFR_X1 MY_CLK_r_REG113_S2 ( .D(n1507), .CK(clk_i), .RN(rst_ni), .Q(n2417), 
        .QN(n2648) );
  DFFR_X1 MY_CLK_r_REG102_S2 ( .D(n1535), .CK(clk_i), .RN(rst_ni), .Q(n2416), 
        .QN(n2619) );
  DFFR_X1 MY_CLK_r_REG106_S2 ( .D(n1536), .CK(clk_i), .RN(rst_ni), .Q(n2415), 
        .QN(n2611) );
  DFFR_X1 MY_CLK_r_REG108_S2 ( .D(n883), .CK(clk_i), .RN(rst_ni), .Q(n2414), 
        .QN(n2637) );
  DFFR_X1 MY_CLK_r_REG111_S2 ( .D(n1508), .CK(clk_i), .RN(rst_ni), .Q(n2413), 
        .QN(n2635) );
  DFFR_X1 MY_CLK_r_REG92_S2 ( .D(n1509), .CK(clk_i), .RN(rst_ni), .Q(n2412), 
        .QN(n2622) );
  DFFR_X1 MY_CLK_r_REG89_S2 ( .D(n1510), .CK(clk_i), .RN(rst_ni), .Q(n2411), 
        .QN(n2630) );
  DFFR_X1 MY_CLK_r_REG2_S2 ( .D(n2031), .CK(clk_i), .RN(rst_ni), .Q(n2410), 
        .QN(n2605) );
  DFFR_X1 MY_CLK_r_REG97_S2 ( .D(n1512), .CK(clk_i), .RN(rst_ni), .Q(n2409), 
        .QN(n2650) );
  DFFR_X1 MY_CLK_r_REG99_S2 ( .D(n1513), .CK(clk_i), .RN(rst_ni), .Q(n2408), 
        .QN(n2646) );
  DFFR_X1 MY_CLK_r_REG19_S2 ( .D(n1534), .CK(clk_i), .RN(rst_ni), .Q(n2407) );
  DFFR_X1 MY_CLK_r_REG71_S2 ( .D(n1576), .CK(clk_i), .RN(rst_ni), .Q(n2406), 
        .QN(n2596) );
  DFFR_X1 MY_CLK_r_REG73_S2 ( .D(n1578), .CK(clk_i), .RN(rst_ni), .Q(n2405), 
        .QN(n2660) );
  DFFR_X1 MY_CLK_r_REG76_S2 ( .D(n1580), .CK(clk_i), .RN(rst_ni), .Q(n2404), 
        .QN(n2661) );
  DFFR_X1 MY_CLK_r_REG74_S2 ( .D(n1582), .CK(clk_i), .RN(rst_ni), .Q(n2403), 
        .QN(n2631) );
  DFFR_X1 MY_CLK_r_REG75_S2 ( .D(n1584), .CK(clk_i), .RN(rst_ni), .Q(n2402), 
        .QN(n2632) );
  DFFR_X1 MY_CLK_r_REG61_S2 ( .D(n1794), .CK(clk_i), .RN(rst_ni), .Q(n2401), 
        .QN(n2657) );
  DFFR_X1 MY_CLK_r_REG39_S2 ( .D(n1654), .CK(clk_i), .RN(rst_ni), .Q(n2400), 
        .QN(n2655) );
  DFFR_X1 MY_CLK_r_REG60_S2 ( .D(n1806), .CK(clk_i), .RN(rst_ni), .Q(n2399), 
        .QN(n2658) );
  DFFR_X1 MY_CLK_r_REG38_S2 ( .D(n1796), .CK(clk_i), .RN(rst_ni), .Q(n2398), 
        .QN(n2656) );
  DFFR_X1 MY_CLK_r_REG43_S2 ( .D(n1805), .CK(clk_i), .RN(rst_ni), .Q(n2397), 
        .QN(n2651) );
  DFFR_X1 MY_CLK_r_REG21_S2 ( .D(n1656), .CK(clk_i), .RN(rst_ni), .Q(n2396), 
        .QN(n2654) );
  DFFR_X1 MY_CLK_r_REG20_S2 ( .D(n1803), .CK(clk_i), .RN(rst_ni), .Q(n2395), 
        .QN(n2653) );
  DFFR_X1 MY_CLK_r_REG64_S2 ( .D(n1802), .CK(clk_i), .RN(rst_ni), .Q(n2394), 
        .QN(n2652) );
  DFFR_X1 MY_CLK_r_REG233_S2 ( .D(n2075), .CK(clk_i), .RN(rst_ni), .Q(n2393), 
        .QN(n2604) );
  DFFR_X1 MY_CLK_r_REG237_S2 ( .D(n2028), .CK(clk_i), .RN(rst_ni), .Q(n2392), 
        .QN(n2602) );
  DFFR_X1 MY_CLK_r_REG235_S2 ( .D(n2026), .CK(clk_i), .RN(rst_ni), .Q(n2391), 
        .QN(n2603) );
  DFFR_X1 MY_CLK_r_REG72_S2 ( .D(n2077), .CK(clk_i), .RN(rst_ni), .Q(n2390) );
  DFFR_X1 MY_CLK_r_REG65_S2 ( .D(n2076), .CK(clk_i), .RN(rst_ni), .Q(n2389), 
        .QN(n2606) );
  DFFR_X1 MY_CLK_r_REG17_S2 ( .D(n1620), .CK(clk_i), .RN(rst_ni), .Q(n2388) );
  DFFR_X1 MY_CLK_r_REG66_S2 ( .D(n2030), .CK(clk_i), .RN(rst_ni), .Q(n2387), 
        .QN(n2633) );
  DFFR_X1 MY_CLK_r_REG1_S2 ( .D(n1963), .CK(clk_i), .RN(rst_ni), .Q(n2386), 
        .QN(n2634) );
  DFFR_X1 MY_CLK_r_REG67_S2 ( .D(n2002), .CK(clk_i), .RN(rst_ni), .Q(n2385), 
        .QN(n2609) );
  DFFR_X1 MY_CLK_r_REG240_S2 ( .D(n2024), .CK(clk_i), .RN(rst_ni), .Q(n2384)
         );
  DFFR_X1 MY_CLK_r_REG238_S1 ( .D(n2080), .CK(clk_i), .RN(rst_ni), .Q(n2383)
         );
  DFFR_X1 MY_CLK_r_REG239_S1 ( .D(n2023), .CK(clk_i), .RN(rst_ni), .Q(n2382)
         );
  DFFR_X1 MY_CLK_r_REG236_S1 ( .D(n2027), .CK(clk_i), .RN(rst_ni), .Q(n2381)
         );
  DFFR_X1 MY_CLK_r_REG234_S1 ( .D(n2025), .CK(clk_i), .RN(rst_ni), .Q(n2380)
         );
  DFFR_X1 MY_CLK_r_REG232_S1 ( .D(n2029), .CK(clk_i), .RN(rst_ni), .Q(n2379)
         );
  DFFR_X1 MY_CLK_r_REG215_S1 ( .D(n2081), .CK(clk_i), .RN(rst_ni), .Q(n2378)
         );
  DFFR_X1 MY_CLK_r_REG0_S1 ( .D(n2079), .CK(clk_i), .RN(rst_ni), .Q(n2377) );
  DFFS_X1 MY_CLK_r_REG123_S1 ( .D(n1262), .CK(clk_i), .SN(rst_ni), .Q(n2376)
         );
  DFFS_X1 MY_CLK_r_REG93_S1 ( .D(n1333), .CK(clk_i), .SN(rst_ni), .Q(n2375) );
  DFFR_X1 MY_CLK_r_REG87_S2 ( .D(n1542), .CK(clk_i), .RN(rst_ni), .Q(n2374), 
        .QN(n2636) );
  DFFR_X1 MY_CLK_r_REG10_S2 ( .D(n1524), .CK(clk_i), .RN(rst_ni), .Q(n2373) );
  DFFR_X1 MY_CLK_r_REG86_S2 ( .D(n1547), .CK(clk_i), .RN(rst_ni), .Q(n2372), 
        .QN(n2664) );
  DFFR_X1 MY_CLK_r_REG85_S2 ( .D(n1550), .CK(clk_i), .RN(rst_ni), .Q(n2371), 
        .QN(n2665) );
  DFFR_X1 MY_CLK_r_REG84_S2 ( .D(n1553), .CK(clk_i), .RN(rst_ni), .Q(n2370), 
        .QN(n2666) );
  DFFR_X1 MY_CLK_r_REG83_S2 ( .D(n1556), .CK(clk_i), .RN(rst_ni), .Q(n2369), 
        .QN(n2663) );
  DFFR_X1 MY_CLK_r_REG82_S2 ( .D(n1559), .CK(clk_i), .RN(rst_ni), .Q(n2368), 
        .QN(n2667) );
  DFFR_X1 MY_CLK_r_REG81_S2 ( .D(n1562), .CK(clk_i), .RN(rst_ni), .Q(n2367), 
        .QN(n2662) );
  DFFR_X1 MY_CLK_r_REG80_S2 ( .D(n1565), .CK(clk_i), .RN(rst_ni), .Q(n2366), 
        .QN(n2668) );
  DFFR_X1 MY_CLK_r_REG79_S2 ( .D(n1568), .CK(clk_i), .RN(rst_ni), .Q(n2365), 
        .QN(n2669) );
  DFFR_X1 MY_CLK_r_REG78_S2 ( .D(n1573), .CK(clk_i), .RN(rst_ni), .Q(n2364), 
        .QN(n2642) );
  INV_X1 U1041 ( .A(n2055), .ZN(n877) );
  INV_X1 U1100 ( .A(n2033), .ZN(n1137) );
  INV_X1 U2037 ( .A(n2051), .ZN(n876) );
  INV_X1 U2039 ( .A(n2126), .ZN(n873) );
  INV_X1 U2040 ( .A(n2125), .ZN(n861) );
  INV_X1 U2049 ( .A(n2074), .ZN(n882) );
  INV_X1 U2051 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__4_), .ZN(n878) );
  INV_X1 U2052 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__3_), .ZN(n875) );
  INV_X1 U2053 ( .A(n2021), .ZN(n884) );
  INV_X1 U2088 ( .A(n2034), .ZN(n1343) );
  INV_X1 U2089 ( .A(n2035), .ZN(n1346) );
  INV_X1 U2090 ( .A(n2036), .ZN(n1350) );
  INV_X1 U2112 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__5_), .ZN(n1523) );
  INV_X1 U2123 ( .A(n1162), .ZN(n725) );
  INV_X1 U2139 ( .A(n1697), .ZN(n712) );
  INV_X1 U2141 ( .A(n624), .ZN(n556) );
  INV_X1 U2143 ( .A(n2127), .ZN(n1216) );
  INV_X1 U2144 ( .A(n2128), .ZN(n902) );
  INV_X1 U2145 ( .A(n2129), .ZN(n903) );
  INV_X1 U2146 ( .A(n2130), .ZN(n904) );
  INV_X1 U2147 ( .A(n2131), .ZN(n905) );
  INV_X1 U2148 ( .A(n1035), .ZN(n728) );
  INV_X1 U2149 ( .A(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mid_pipe_exp_prod_q_1__1_), .ZN(n1117) );
  NOR2_X1 U2152 ( .A1(n574), .A2(flush_i), .ZN(
        gen_operation_groups_0__i_opgroup_block_fmt_out_valid_4_) );
  NOR2_X1 U2154 ( .A1(n584), .A2(flush_i), .ZN(n2083) );
  fpnew_top_DW02_mult_0 gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_mult_325 ( 
        .A({
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_info_a_is_normal_, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[6:0]}), .B({
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_info_b_is_normal_, 
        n2125, n2126, n2127, n2128, n2129, n2130, n2131}), .TC(1'b0), 
        .PRODUCT(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_product), .rst_ni_INV(rst_ni), .clk_i(clk_i) );
  fpnew_top_DW01_inc_2 add_0_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_add_515 ( 
        .A({
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N298, 
        n2600, n1996, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N295, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N294, 
        n2526, n2525, n2505, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N290, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N289}), .SUM({
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N308, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N307, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N306, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N305, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N304, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N303, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N302, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N301, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N300, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N299}), .rst_ni_INV(rst_ni), .clk_i(clk_i) );
  fpnew_top_DW01_sub_6 gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_293 ( 
        .A({1'b0, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_addend[8:0]}), .B({n2449, n2099, n2101, n2103, n2105, n2107, n2109, n2111, n2113, n2115}), 
        .CI(1'b0), .DIFF({
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[9:3], 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N154, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_exponent_difference[1:0]}), .rst_ni_INV(rst_ni), .clk_i(clk_i) );
  fpnew_top_DW01_add_9 add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_add_368_2 ( 
        .A({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_product, 
        1'b0, 1'b0}), .B({1'b0, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted}), .CI(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_inject_carry_in), .SUM(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw), .rst_ni_INV(rst_ni), .clk_i(clk_i) );
  fpnew_top_DW01_sub_7 gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_372 ( 
        .A({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .B(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[27:0]), .CI(1'b0), .DIFF({
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N246, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N245, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N244, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N243, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N242, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N241, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N240, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N239, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N238, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N237, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N236, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N235, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N234, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N233, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N232, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N231, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N230, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N229, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N228, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N227, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N226, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N225, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N224, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N223, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N222, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N221, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N220, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N219}) );
  fpnew_top_DW01_add_8 add_1_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287 ( 
        .A({1'b0, 1'b0, n2117, n2118, n2119, n2120, n2121, n2122, n2123, n2124}), .B({1'b0, 1'b0, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_operand_a[14:7]}), .CI(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_info_b_is_subnormal_), .SUM({SYNOPSYS_UNCONNECTED_1, 
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_8_, 
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_7_, 
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_6_, 
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_5_, 
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_4_, 
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_3_, 
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_2_, 
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_1_, 
        add_0_root_add_1_root_gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_287_A_0_}) );
  fpnew_top_DW01_inc_3 gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_add_542 ( 
        .A({
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_9_, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_8_, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_7_, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_6_, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_5_, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_4_, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_3_, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_2_, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_gt_547_A_1_, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sub_549_A_0_}), .SUM({
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N342, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N341, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N340, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N339, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N338, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N337, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N336, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N335, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N334, 
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N333}) );
  INV_X1 U2124 ( .A(n1649), .ZN(n731) );
  OR2_X2 U1113 ( .A1(n1600), .A2(n1166), .ZN(n1602) );
  OR3_X1 U1083 ( .A1(n1810), .A2(n1865), .A3(n1828), .ZN(n1746) );
  DFFR_X1 MY_CLK_r_REG5_S2 ( .D(n1122), .CK(clk_i), .RN(rst_ni), .Q(n2526) );
  INV_X1 U1033 ( .A(n1338), .ZN(n1583) );
  AND2_X1 U1137 ( .A1(n2637), .A2(n2635), .ZN(n1135) );
  INV_X1 U820 ( .A(n1619), .ZN(n1621) );
  INV_X1 U1008 ( .A(n1864), .ZN(n1069) );
  NAND2_X1 U1166 ( .A1(n2078), .A2(n1227), .ZN(n1275) );
  INV_X1 U2113 ( .A(n2069), .ZN(n1276) );
  INV_X1 U2121 ( .A(n2068), .ZN(n1274) );
  INV_X1 U2142 ( .A(n2058), .ZN(n1278) );
  AND2_X1 U1032 ( .A1(n1760), .A2(n1759), .ZN(n1110) );
  CLKBUF_X1 U846 ( .A(n1183), .Z(n941) );
  INV_X1 U2045 ( .A(n2066), .ZN(n880) );
  INV_X1 U2044 ( .A(n2073), .ZN(n857) );
  INV_X1 U2047 ( .A(n2060), .ZN(n879) );
  INV_X1 U2115 ( .A(n2061), .ZN(n1266) );
  INV_X1 U2043 ( .A(n2072), .ZN(n860) );
  INV_X1 U1110 ( .A(n2053), .ZN(n858) );
  INV_X1 U1040 ( .A(n2056), .ZN(n855) );
  INV_X1 U1039 ( .A(n2057), .ZN(n859) );
  INV_X1 U1111 ( .A(n2052), .ZN(n856) );
  INV_X1 U2038 ( .A(n2050), .ZN(n863) );
  INV_X1 U1042 ( .A(n2054), .ZN(n864) );
  INV_X1 U2057 ( .A(n1673), .ZN(n726) );
  INV_X1 U2136 ( .A(n1683), .ZN(n721) );
  INV_X1 U2058 ( .A(n1682), .ZN(n720) );
  INV_X1 U2135 ( .A(n1669), .ZN(n722) );
  INV_X1 U2150 ( .A(n1680), .ZN(n716) );
  INV_X1 U2060 ( .A(n1167), .ZN(n717) );
  INV_X1 U2042 ( .A(n2071), .ZN(n866) );
  INV_X1 U2134 ( .A(n1700), .ZN(n729) );
  INV_X1 U2125 ( .A(n1666), .ZN(n730) );
  INV_X1 U2138 ( .A(n1678), .ZN(n714) );
  INV_X1 U2061 ( .A(n1696), .ZN(n713) );
  INV_X1 U2137 ( .A(n1645), .ZN(n719) );
  INV_X1 U2041 ( .A(n2070), .ZN(n881) );
  INV_X1 U2117 ( .A(n2064), .ZN(n1268) );
  INV_X1 U2116 ( .A(n2059), .ZN(n1267) );
  INV_X1 U2062 ( .A(n1652), .ZN(n727) );
  OAI211_X1 U734 ( .C1(n1851), .C2(n850), .A(n2680), .B(n2679), .ZN(n2678) );
  NAND2_X1 U735 ( .A1(n1148), .A2(n2431), .ZN(n2674) );
  NAND2_X1 U737 ( .A1(n922), .A2(n2438), .ZN(n2675) );
  BUF_X1 U738 ( .A(n1251), .Z(n1168) );
  CLKBUF_X2 U739 ( .A(n1808), .Z(n1138) );
  OR2_X1 U740 ( .A1(n1084), .A2(n2624), .ZN(n2683) );
  OR2_X1 U741 ( .A1(n2448), .A2(n2599), .ZN(n2689) );
  AND2_X1 U744 ( .A1(n2622), .A2(n2630), .ZN(n1136) );
  CLKBUF_X1 U749 ( .A(n1143), .Z(n1180) );
  AND3_X1 U750 ( .A1(n1002), .A2(n1003), .A3(n1665), .ZN(n969) );
  CLKBUF_X1 U752 ( .A(n1138), .Z(n1022) );
  AND3_X1 U758 ( .A1(n1040), .A2(n1039), .A3(n1038), .ZN(n1020) );
  CLKBUF_X1 U759 ( .A(n1714), .Z(n965) );
  AND2_X1 U763 ( .A1(n1025), .A2(n1758), .ZN(n1112) );
  NAND2_X1 U764 ( .A1(n1709), .A2(n1801), .ZN(n1868) );
  OAI221_X1 U767 ( .B1(n1862), .B2(n1868), .C1(n1861), .C2(n1860), .A(n1859), 
        .ZN(n1881) );
  CLKBUF_X1 U768 ( .A(n1889), .Z(n939) );
  INV_X1 U778 ( .A(n2063), .ZN(n1269) );
  AND4_X1 U801 ( .A1(n718), .A2(n717), .A3(n725), .A4(n728), .ZN(n1463) );
  NAND2_X1 U804 ( .A1(n1467), .A2(n1121), .ZN(n1469) );
  CLKBUF_X1 U805 ( .A(n973), .Z(n846) );
  OAI221_X1 U807 ( .B1(n1886), .B2(n1769), .C1(n1768), .C2(n1073), .A(n1767), 
        .ZN(n1982) );
  INV_X1 U808 ( .A(n2062), .ZN(n1270) );
  CLKBUF_X1 U814 ( .A(n1443), .Z(n1176) );
  AND2_X1 U815 ( .A1(n723), .A2(n722), .ZN(n1467) );
  INV_X1 U826 ( .A(n2067), .ZN(n862) );
  AND4_X1 U829 ( .A1(n731), .A2(n730), .A3(n729), .A4(n728), .ZN(n948) );
  OR2_X1 U833 ( .A1(n2604), .A2(n1853), .ZN(n2677) );
  CLKBUF_X1 U836 ( .A(n1593), .Z(n1178) );
  INV_X1 U839 ( .A(n2082), .ZN(n1227) );
  CLKBUF_X1 U843 ( .A(n1593), .Z(n1179) );
  CLKBUF_X1 U845 ( .A(n978), .Z(n984) );
  NAND2_X1 U847 ( .A1(n1329), .A2(n1324), .ZN(n1579) );
  NAND2_X1 U853 ( .A1(n1179), .A2(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_sum_raw[17]), .ZN(n2687) );
  INV_X1 U855 ( .A(n2065), .ZN(n865) );
  INV_X1 U866 ( .A(n1643), .ZN(n723) );
  INV_X1 U867 ( .A(n1161), .ZN(n718) );
  INV_X1 U874 ( .A(n1686), .ZN(n724) );
  CLKBUF_X1 U876 ( .A(n1063), .Z(n962) );
  AND4_X1 U880 ( .A1(n2526), .A2(n2505), .A3(n2525), .A4(n2373), .ZN(n2597) );
  NOR2_X1 U882 ( .A1(n1084), .A2(n2419), .ZN(n2599) );
  XOR2_X1 U883 ( .A(n2531), .B(n2614), .Z(n2600) );
  NAND2_X1 U884 ( .A1(n2678), .A2(n2677), .ZN(n1922) );
  NAND4_X1 U887 ( .A1(n2673), .A2(n2672), .A3(n2671), .A4(n2670), .ZN(n1822)
         );
  OR2_X1 U891 ( .A1(n2547), .A2(n1184), .ZN(n2670) );
  OR2_X1 U900 ( .A1(n2546), .A2(n1139), .ZN(n2671) );
  NAND2_X1 U915 ( .A1(n1183), .A2(n2435), .ZN(n2672) );
  NAND2_X1 U917 ( .A1(n1181), .A2(n2438), .ZN(n2673) );
  NAND4_X1 U927 ( .A1(n2675), .A2(n2674), .A3(n1031), .A4(n1030), .ZN(n1688)
         );
  NAND4_X1 U937 ( .A1(n2676), .A2(n1715), .A3(n1717), .A4(n1718), .ZN(n1736)
         );
  NAND4_X1 U942 ( .A1(n1813), .A2(n1710), .A3(n1711), .A4(n1018), .ZN(n2676)
         );
  OR2_X1 U950 ( .A1(n2603), .A2(n1850), .ZN(n2679) );
  OR2_X1 U951 ( .A1(n2391), .A2(n2602), .ZN(n2680) );
  OAI211_X1 U955 ( .C1(n2550), .C2(n1184), .A(n1679), .B(n2681), .ZN(n1737) );
  OR2_X1 U959 ( .A1(n2551), .A2(n1139), .ZN(n2681) );
  OAI211_X1 U965 ( .C1(n2653), .C2(n1027), .A(n1606), .B(n2682), .ZN(n1866) );
  OR2_X1 U968 ( .A1(n2568), .A2(n1808), .ZN(n2682) );
  NAND4_X1 U969 ( .A1(n2684), .A2(n2600), .A3(n1996), .A4(n2683), .ZN(n2690)
         );
  AND2_X2 U981 ( .A1(n2685), .A2(n2597), .ZN(n2684) );
  INV_X1 U983 ( .A(n1526), .ZN(n2685) );
  INV_X1 U996 ( .A(n1467), .ZN(n1470) );
  NAND3_X1 U999 ( .A1(n2688), .A2(n2687), .A3(n2686), .ZN(n1666) );
  OR2_X1 U1004 ( .A1(n2568), .A2(n1194), .ZN(n2686) );
  NAND2_X1 U1022 ( .A1(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_N236), .A2(n1141), .ZN(n2688) );
  XOR2_X1 U1028 ( .A(n1407), .B(n1443), .Z(
        gen_operation_groups_0__i_opgroup_block_gen_parallel_slices_4__active_format_i_fmt_slice_gen_num_lanes_0__active_lane_lane_instance_i_fma_addend_shifted[5]) );
  NAND2_X1 U1035 ( .A1(n2690), .A2(n2689), .ZN(n1533) );
  INV_X1 U1036 ( .A(n2124), .ZN(n894) );
  INV_X1 U1043 ( .A(n2123), .ZN(n895) );
  INV_X1 U1044 ( .A(n2121), .ZN(n897) );
  INV_X1 U1045 ( .A(n2120), .ZN(n889) );
  INV_X1 U1063 ( .A(n2118), .ZN(n891) );
  CLKBUF_X3 U1064 ( .A(n1251), .Z(n1172) );
  AND2_X1 U1065 ( .A1(n2553), .A2(n1999), .ZN(n2691) );
  AND2_X1 U1066 ( .A1(n2554), .A2(n1999), .ZN(n2692) );
  AND2_X1 U1069 ( .A1(n2555), .A2(n1999), .ZN(n2693) );
  AND2_X1 U1070 ( .A1(n2556), .A2(n1999), .ZN(n2694) );
  AND2_X1 U1071 ( .A1(n2557), .A2(n1999), .ZN(n2695) );
  AND2_X1 U1073 ( .A1(n2558), .A2(n1999), .ZN(n2696) );
  AND2_X1 U1074 ( .A1(n2559), .A2(n1999), .ZN(n2697) );
  AND2_X1 U1075 ( .A1(n2560), .A2(n1999), .ZN(n2698) );
  CLKBUF_X1 U1076 ( .A(n1194), .Z(n1192) );
  INV_X2 U1077 ( .A(n1598), .ZN(n1141) );
  NOR2_X1 U1085 ( .A1(n1060), .A2(n1622), .ZN(n2699) );
  NAND2_X1 U1086 ( .A1(n1473), .A2(n947), .ZN(n2700) );
  CLKBUF_X1 U1087 ( .A(n1961), .Z(n1194) );
  CLKBUF_X1 U1088 ( .A(n1194), .Z(n1193) );
endmodule

