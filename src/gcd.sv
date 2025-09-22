module gcd #(
    parameter int N = 8  // Number of bits of the input and output
) (
    input logic [N-1:0] id_x,  // u[N 0]: Input x
    input logic [N-1:0] id_y,  // u[N 0]: Input y
    input logic ic_val,  // Valid input
    input logic ic_rstn,  // Active-low reset signal
    input logic ic_clk,  // Clock signal
    output logic [N-1:0] od_gcd,  // u[N 0]: Output gcd
    output logic oc_val,  // Valid output
    output logic oc_busy  // Busy signal
);


endmodule
