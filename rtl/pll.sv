`timescale 1ns / 1ps
// Fixed Xilinx UltraScale+ MMCME4_ADV PLL for Asteroids (VCO=900.000MHz err=0.04%)
// outclk_0=12.1008MHz (target 12.096MHz), outclk_1=6.0504MHz (div2+BUFG), outclk_2=128.571MHz
/* verilator lint_off UNUSEDSIGNAL */
module pll (
	input wire refclk, input wire rst,
	output wire outclk_0, output wire outclk_1, output wire outclk_2,
	output wire outclk_3, output wire outclk_4, output wire outclk_5,
	output wire locked, input wire [63:0] reconfig_to_pll, output wire [63:0] reconfig_from_pll
);
	assign reconfig_from_pll = 64'd0;
	wire clk1_unused;
	kv260_pll_mmcm #(.CLKIN_PERIOD_NS(20.000),.MULT_F(18.000),.DIVCLK_DIVIDE(1),.CLK0_DIVIDE_F(74.375),.CLK1_DIVIDE(128),.CLK2_DIVIDE(7),.CLK3_DIVIDE(74),.CLK4_DIVIDE(74),.CLK5_DIVIDE(74)) u_mmcm (
		.refclk(refclk),.rst(rst),.outclk_0(outclk_0),.outclk_1(clk1_unused),.outclk_2(outclk_2),.outclk_3(outclk_3),.outclk_4(outclk_4),.outclk_5(outclk_5),.locked(locked));
	reg div2 = 1'b0; always @(posedge outclk_0) div2 <= ~div2;
	BUFG u_bufg_clk1 (.I(div2), .O(outclk_1));
endmodule
module pll2 (input wire refclk, input wire rst, output wire outclk_0, output wire outclk_1, output wire locked, input wire [63:0] reconfig_to_pll, output wire [63:0] reconfig_from_pll);
	assign reconfig_from_pll = 64'd0; assign outclk_0 = refclk; assign outclk_1 = refclk; assign locked = 1'b1;
endmodule
module pll_cfg (input wire mgmt_clk, input wire mgmt_reset, output wire mgmt_waitrequest, input wire mgmt_read, input wire mgmt_write, output wire [31:0] mgmt_readdata, input wire [5:0] mgmt_address, input wire [31:0] mgmt_writedata, output wire [63:0] reconfig_to_pll, input wire [63:0] reconfig_from_pll);
	assign mgmt_waitrequest = 1'b0; assign mgmt_readdata = 32'd0; assign reconfig_to_pll = 64'd0;
endmodule
/* verilator lint_on UNUSEDSIGNAL */
