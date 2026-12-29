module barrel_shifter (
    input wire [7:0] data_in,
    input wire [2:0] amt,
    input wire lr,
    output wire [7:0] data_out
);

    wire [7:0] r0, r1, r2;

    assign r0 = amt[0] ? {data_in[0], data_in[7:1]} : data_in;
    assign r1 = amt[1] ? {r0[1:0], r0[7:2]} : r0;
    assign r2 = amt[2] ? {r1[3:0], r1[7:4]} : r1;

    wire [7:0] l0, l1, l2;

    assign l0 = amt[0] ? {data_in[6:0], data_in[7]} : data_in;
    assign l1 = amt[1] ? {l0[5:0], l0[7:6]} : l0;
    assign l2 = amt[2] ? {l1[3:0], l1[7:4]} : l1;

    assign data_out = lr ? r2 : l2;

endmodule
