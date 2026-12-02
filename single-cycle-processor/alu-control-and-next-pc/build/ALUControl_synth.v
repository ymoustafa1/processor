module ALUControl
  (input  [1:0] ALUOp,
   input  [5:0] Funct,
   output [3:0] ALUOperation,
   output ALUValid);
  wire n4;
  wire n6;
  wire n8;
  wire n10;
  wire n12;
  wire n14;
  wire n16;
  wire n18;
  wire n20;
  wire [3:0] n23;
  wire n26;
  wire [3:0] n28;
  wire n30;
  wire [3:0] n32;
  wire n34;
  wire [3:0] n36;
  wire n38;
  wire [3:0] n40;
  wire n42;
  wire [3:0] n44;
  wire n46;
  wire [3:0] n48;
  wire n50;
  wire [3:0] n52;
  wire n54;
  wire [3:0] n56;
  wire n58;
  assign ALUOperation = n56; //(module output)
  assign ALUValid = n58; //(module output)
  /*# ALUControl.vhd:18:23 */
  assign n4 = ALUOp == 2'b00;
  /*# ALUControl.vhd:22:23 */
  assign n6 = ALUOp == 2'b01;
  /*# ALUControl.vhd:26:23 */
  assign n8 = ALUOp == 2'b10;
  /*# ALUControl.vhd:28:27 */
  assign n10 = Funct == 6'b100000;
  /*# ALUControl.vhd:32:27 */
  assign n12 = Funct == 6'b100010;
  /*# ALUControl.vhd:36:27 */
  assign n14 = Funct == 6'b100100;
  /*# ALUControl.vhd:40:27 */
  assign n16 = Funct == 6'b100101;
  /*# ALUControl.vhd:44:27 */
  assign n18 = Funct == 6'b100111;
  /*# ALUControl.vhd:48:27 */
  assign n20 = Funct == 6'b101010;
  /*# ALUControl.vhd:47:17 */
  assign n23 = n20 ? 4'b0111 : 4'b0010;
  /*# ALUControl.vhd:47:17 */
  assign n26 = n20 ? 1'b1 : 1'b0;
  /*# ALUControl.vhd:43:17 */
  assign n28 = n18 ? 4'b1100 : n23;
  /*# ALUControl.vhd:43:17 */
  assign n30 = n18 ? 1'b1 : n26;
  /*# ALUControl.vhd:39:17 */
  assign n32 = n16 ? 4'b0001 : n28;
  /*# ALUControl.vhd:39:17 */
  assign n34 = n16 ? 1'b1 : n30;
  /*# ALUControl.vhd:35:17 */
  assign n36 = n14 ? 4'b0000 : n32;
  /*# ALUControl.vhd:35:17 */
  assign n38 = n14 ? 1'b1 : n34;
  /*# ALUControl.vhd:31:17 */
  assign n40 = n12 ? 4'b0110 : n36;
  /*# ALUControl.vhd:31:17 */
  assign n42 = n12 ? 1'b1 : n38;
  /*# ALUControl.vhd:27:17 */
  assign n44 = n10 ? 4'b0010 : n40;
  /*# ALUControl.vhd:27:17 */
  assign n46 = n10 ? 1'b1 : n42;
  /*# ALUControl.vhd:25:13 */
  assign n48 = n8 ? n44 : 4'b0010;
  /*# ALUControl.vhd:25:13 */
  assign n50 = n8 ? n46 : 1'b0;
  /*# ALUControl.vhd:21:13 */
  assign n52 = n6 ? 4'b0110 : n48;
  /*# ALUControl.vhd:21:13 */
  assign n54 = n6 ? 1'b1 : n50;
  /*# ALUControl.vhd:17:13 */
  assign n56 = n4 ? 4'b0010 : n52;
  /*# ALUControl.vhd:17:13 */
  assign n58 = n4 ? 1'b1 : n54;
endmodule

