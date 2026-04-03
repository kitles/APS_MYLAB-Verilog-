module fulladder4(
    input  [3:0] a_i,
    input  [3:0] b_i,
    input  carry_i,
    output [3:0] sum_o,
    output carry_o
);

wire [3:0]c;

	sumator sum_0(
		.a_i(a_i[0]),
		.b_i(b_i[0]),
		.c_i(carry_i),
		.c_o(c[0]),
		.s_o(sum_o[0])
		);
		
	sumator sum_1(
		.a_i(a_i[1]),
		.b_i(b_i[1]),
		.c_i(c[0]),
		.c_o(c[1]),
		.s_o(sum_o[1])
		);
		
	sumator sum_2(
		.a_i(a_i[2]),
		.b_i(b_i[2]),
		.c_i(c[1]),
		.c_o(c[2]),
		.s_o(sum_o[2])
		);
		
	sumator sum_3(
		.a_i(a_i[3]),
		.b_i(b_i[3]),
		.c_i(c[2]),
		.c_o(carry_o),
		.s_o(sum_o[3])
		);
		
endmodule
