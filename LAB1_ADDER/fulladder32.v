module fulladder32(
    input  [31:0] a_i,
    input  [31:0] b_i,
    input  carry_i,
    output [31:0] sum_o,
    output carry_o
);
wire [7:0]c;

	fulladder4 sum_0(
		.a_i(a_i[3:0]),
		.b_i(b_i[3:0]),
		.carry_i(carry_i),
		.carry_o(c[0]),
		.sum_o(sum_o[3:0])
		);		
	fulladder4 sum_1(
		.a_i(a_i[7:4]),
		.b_i(b_i[7:4]),
		.carry_i(c[0]),
		.carry_o(c[1]),
		.sum_o(sum_o[7:4])
		);
		fulladder4 sum_2(
		.a_i(a_i[11:8]),
		.b_i(b_i[11:8]),
		.carry_i(c[1]),
		.carry_o(c[2]),
		.sum_o(sum_o[11:8])
		);
			fulladder4 sum_3(
		.a_i(a_i[15:12]),
		.b_i(b_i[15:12]),
		.carry_i(c[2]),
		.carry_o(c[3]),
		.sum_o(sum_o[15:12])
		);
			fulladder4 sum_4(
		.a_i(a_i[19:16]),
		.b_i(b_i[19:16]),
		.carry_i(c[3]),
		.carry_o(c[4]),
		.sum_o(sum_o[19:16])
		);
			fulladder4 sum_5(
		.a_i(a_i[23:20]),
		.b_i(b_i[23:20]),
		.carry_i(c[4]),
		.carry_o(c[5]),
		.sum_o(sum_o[23:20])
		);
			fulladder4 sum_6(
		.a_i(a_i[27:24]),
		.b_i(b_i[27:24]),
		.carry_i(c[5]),
		.carry_o(c[6]),
		.sum_o(sum_o[27:24])
		);
			fulladder4 sum_7(
		.a_i(a_i[31:28]),
		.b_i(b_i[31:28]),
		.carry_i(c[6]),
		.carry_o(carry_o),
		.sum_o(sum_o[31:28])
		);
		
endmodule
