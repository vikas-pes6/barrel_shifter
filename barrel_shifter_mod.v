module barrel_shifter (
    input wire [7:0] data_in,
    input wire [2:0] amt,
    input wire lr,
    output wire [7:0] data_out
);

    wire [7:0] r0, r1, r2,data;

    assign data = lr? data_in: {data_in[0],data_in[1],data_in[2],data_in[3],data_in[4],data_in[5],data_in[6],data_in[7]};

    assign r0 = amt[0] ? {data[0], data[7:1]} : data;
    assign r1 = amt[1] ? {r0[1:0], r0[7:2]} : r0;
    assign r2 = amt[2] ? {r1[3:0], r1[7:4]} : r1;

    assign data_out = lr? r2: {r2[0],r2[1],r2[2],r2[3],r2[4],r2[5],r2[6],r2[7]};

endmodule
