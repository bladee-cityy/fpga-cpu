module four_bit_adder(a, b, sum, cout); //initially included wire declaration in here, fixed that
	input [3:0] a, b; //learned difference between array and bus in declaration
	wire cin[3:0], cout_int[2:0];
	output cout;
	output [3:0] sum;
	
	full_adder fa0(.a(a[0]), .b(b[0]), .cin(0), .sum(sum[0]), .cout(cout_int[0])); //first time declaring an instance
	full_adder fa1(.a(a[1]), .b(b[1]), .cin(cout_int[0]), .sum(sum[1]), .cout(cout_int[1]));
	full_adder fa2(.a(a[2]), .b(b[2]), .cin(cout_int[1]), .sum(sum[2]), .cout(cout_int[2]));
	full_adder fa3(.a(a[3]), .b(b[3]), .cin(cout_int[2]), .sum(sum[3]), .cout(cout));
	//functions on my DE10-Lite FPGA, used pin planner for pin assignments
endmodule

module full_adder(input a, b, cin, output sum, cout); //created in a separate file
	assign sum = a ^ b ^ cin;
	assign cout = (b & cin) | (a & (cin | b));
endmodule