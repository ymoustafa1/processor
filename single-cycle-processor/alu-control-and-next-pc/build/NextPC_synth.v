module mux2_Bbehaviour_32
  (input  read_sel,
   input  [31:0] i0,
   input  [31:0] i1,
   output [31:0] data);
  wire n33;
  wire [31:0] n34;
  assign data = n34; //(module output)
  /*# MUX2.vhd:16:34 */
  assign n33 = ~read_sel;
  /*# MUX2.vhd:16:20 */
  assign n34 = n33 ? i0 : i1;
endmodule

module d_pcreg_32_Bbehaviour_32
  (input  clk,
   input  rst,
   input  [31:0] d,
   output [31:0] q);
  wire [31:0] n28;
  reg [31:0] n31;
  assign q = n31; //(module output)
  /*# D_PCReg_32.vhd:19:13 */
  assign n28 = rst ? 32'b00000000000000000000000000000000 : d;
  /*# D_PCReg_32.vhd:18:9 */
  always @(posedge clk)
    n31 <= n28;
endmodule

module NextPC
  (input  CLK,
   input  RST,
   input  Branch,
   input  Jump,
   input  Zero,
   input  [31:0] Instr,
   output [31:0] PC);
  wire [31:0] currentpc;
  wire [31:0] pcplus4;
  wire [31:0] beqaddress;
  wire [31:0] jaddress;
  wire [31:0] nxtpc;
  wire mux1_sel;
  wire [31:0] mux1_out;
  wire n1;
  wire [31:0] pcreg_n2;
  wire [31:0] n6;
  wire [15:0] n7;
  wire [31:0] n8;
  wire [31:0] n10;
  wire [31:0] n11;
  wire [3:0] n12;
  wire [25:0] n13;
  wire [27:0] n15;
  wire [31:0] n16;
  wire [31:0] mux_1_n17;
  wire [31:0] mux_2_n20;
  assign PC = currentpc; //(module output)
  /*# NextPC.vhd:19:12 */
  assign currentpc = pcreg_n2; // (signal)
  /*# NextPC.vhd:20:12 */
  assign pcplus4 = n6; // (signal)
  /*# NextPC.vhd:21:12 */
  assign beqaddress = n11; // (signal)
  /*# NextPC.vhd:22:12 */
  assign jaddress = n16; // (signal)
  /*# NextPC.vhd:23:12 */
  assign nxtpc = mux_2_n20; // (signal)
  /*# NextPC.vhd:24:12 */
  assign mux1_sel = n1; // (signal)
  /*# NextPC.vhd:25:12 */
  assign mux1_out = mux_1_n17; // (signal)
  /*# NextPC.vhd:28:24 */
  assign n1 = Branch & Zero;
  /*# NextPC.vhd:30:5 */
  d_pcreg_32_Bbehaviour_32 pcreg (
    .clk(CLK),
    .rst(RST),
    .d(nxtpc),
    .q(pcreg_n2));
  /*# NextPC.vhd:40:53 */
  assign n6 = currentpc + 32'b00000000000000000000000000000100;
  /*# NextPC.vhd:44:28 */
  assign n7 = Instr[15:0]; // extract
  /*# NextPC.vhd:44:9 */
  assign n8 = {{16{n7[15]}}, n7}; // sext
  /*# NextPC.vhd:43:14 */
  assign n10 = n8 << 31'b0000000000000000000000000000010;
  /*# NextPC.vhd:42:54 */
  assign n11 = pcplus4 + n10;
  /*# NextPC.vhd:48:24 */
  assign n12 = pcplus4[31:28]; // extract
  /*# NextPC.vhd:48:47 */
  assign n13 = Instr[25:0]; // extract
  /*# NextPC.vhd:48:61 */
  assign n15 = {n13, 2'b00};
  /*# NextPC.vhd:48:39 */
  assign n16 = {n12, n15};
  /*# NextPC.vhd:50:5 */
  mux2_Bbehaviour_32 mux_1 (
    .read_sel(mux1_sel),
    .i0(pcplus4),
    .i1(beqaddress),
    .data(mux_1_n17));
  /*# NextPC.vhd:59:5 */
  mux2_Bbehaviour_32 mux_2 (
    .read_sel(Jump),
    .i0(mux1_out),
    .i1(jaddress),
    .data(mux_2_n20));
endmodule

