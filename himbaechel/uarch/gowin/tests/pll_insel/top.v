// An rPLL fed from the GW1NZ-1 dedicated PLL pad (IOR5A, pin 33).
module top (input clk, input d, output q);
wire pco;
rPLL pll (.CLKIN(clk), .CLKFB(1'b0), .RESET(1'b0), .RESET_P(1'b0), .FBDSEL(6'b0), .IDSEL(6'b0), .ODSEL(6'b0),
          .PSDA(4'b0), .DUTYDA(4'b0), .FDLY(4'b1111), .CLKOUT(pco), .LOCK(), .CLKOUTP(), .CLKOUTD(), .CLKOUTD3());
defparam pll.FCLKIN = "27";
defparam pll.FBDIV_SEL = 3;
defparam pll.ODIV_SEL = 4;
defparam pll.DEVICE = "GW1NZ-1";
reg s1, s2;
always @(posedge pco) begin
    s1 <= d;
    s2 <= s1;
end
assign q = s2;
endmodule
