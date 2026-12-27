module half_adder (
    input  wire a, b,
    output wire sum, carry
);
    assign sum   = a ^ b;   // ^ means XOR
    assign carry = a & b;   // & means AND
endmodule