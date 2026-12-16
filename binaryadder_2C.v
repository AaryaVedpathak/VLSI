module binaryadder_2C (
    input  wire signed [7:0] a,
    input  wire signed [7:0] b,
    output wire signed [8:0] res
);
    // 2's complement signed addition (sign-extended to 9 bits to hold sums from -256 to +254)
    assign res = {a[7], a} + {b[7], b};
endmodule

module tb_binaryadder;
    reg  signed [7:0] a;
    reg  signed [7:0] b;
    wire signed [8:0] res;

    binaryadder_2C dut (
        .a(a),
        .b(b),
        .res(res)
    );

    initial begin
        a =  8'sd45; b = -8'sd20; #1;
        $display("%0d + (%0d) = %0d (hex 9'h%03h)", a, b, res, res);

        a = -8'sd20; b = -8'sd45; #1;
        $display("%0d + (%0d) = %0d (hex 9'h%03h)", a, b, res, res);

        a =  8'sd100; b =  8'sd50; #1;
        $display("%0d + (%0d) = %0d (hex 9'h%03h)", a, b, res, res);

        $finish;
    end
endmodule
