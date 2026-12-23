// FLASH64KZ with its address pins from IBUFs (GW1NZ-1).
module top (clk, x0, x1, x2, x3, x4, y0, y1, y2, y3, y4, y5, se_en, q0, q1, q2, q3);
input clk, x0, x1, x2, x3, x4, y0, y1, y2, y3, y4, y5, se_en;
output q0, q1, q2, q3;
wire g, vcc;
GND gnd (.G(g));
VCC vc (.V(vcc));
wire i_clk; IBUF ib_clk (.I(clk), .O(i_clk));
wire i_x0; IBUF ib_x0 (.I(x0), .O(i_x0));
wire i_x1; IBUF ib_x1 (.I(x1), .O(i_x1));
wire i_x2; IBUF ib_x2 (.I(x2), .O(i_x2));
wire i_x3; IBUF ib_x3 (.I(x3), .O(i_x3));
wire i_x4; IBUF ib_x4 (.I(x4), .O(i_x4));
wire i_y0; IBUF ib_y0 (.I(y0), .O(i_y0));
wire i_y1; IBUF ib_y1 (.I(y1), .O(i_y1));
wire i_y2; IBUF ib_y2 (.I(y2), .O(i_y2));
wire i_y3; IBUF ib_y3 (.I(y3), .O(i_y3));
wire i_y4; IBUF ib_y4 (.I(y4), .O(i_y4));
wire i_y5; IBUF ib_y5 (.I(y5), .O(i_y5));
wire i_se_en; IBUF ib_se_en (.I(se_en), .O(i_se_en));
wire se;
DFF fse (.D(i_se_en), .CLK(i_clk), .Q(se));
wire d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12, d13, d14, d15, d16, d17, d18, d19, d20, d21, d22, d23, d24, d25, d26, d27, d28, d29, d30, d31;
FLASH64KZ fl (.XADR({i_x4, i_x3, i_x2, i_x1, i_x0}), .YADR({i_y5, i_y4, i_y3, i_y2, i_y1, i_y0}), .XE(vcc), .YE(vcc), .SE(se), .ERASE(g), .PROG(g), .NVSTR(g), .DIN({g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g, g}), .DOUT({d31, d30, d29, d28, d27, d26, d25, d24, d23, d22, d21, d20, d19, d18, d17, d16, d15, d14, d13, d12, d11, d10, d9, d8, d7, d6, d5, d4, d3, d2, d1, d0}));
wire r0; DFF fq0 (.D(d0), .CLK(i_clk), .Q(r0)); OBUF ob0 (.I(r0), .O(q0));
wire r1; DFF fq1 (.D(d1), .CLK(i_clk), .Q(r1)); OBUF ob1 (.I(r1), .O(q1));
wire r2; DFF fq2 (.D(d2), .CLK(i_clk), .Q(r2)); OBUF ob2 (.I(r2), .O(q2));
wire r3; DFF fq3 (.D(d3), .CLK(i_clk), .Q(r3)); OBUF ob3 (.I(r3), .O(q3));
endmodule
