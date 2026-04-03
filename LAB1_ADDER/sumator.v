module sumator(
	input a_i,
	input b_i,
	input c_i,
	output s_o,
	output c_o);
	
assign c_o = (a_i & b_i) | (a_i & c_i) |(b_i & c_i);
assign s_o = (a_i ^ b_i) ^ c_i;  

endmodule
