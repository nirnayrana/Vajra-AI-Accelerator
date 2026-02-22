module systolic_array_nxn #(
    parameter N = 4 // Scaling factor
)(
    input  wire clk,
    input  wire rst_n,
    input  wire en,
    input  wire signed [7:0]  row_in [0:N-1], // Top-side inputs
    input  wire signed [7:0]  col_in [0:N-1], // Left-side inputs
    output wire signed [31:0] result [0:N-1][0:N-1]
);

    // Internal routing fabric
    wire signed [7:0] h_wire [0:N][0:N-1];
    wire signed [7:0] v_wire [0:N-1][0:N];

    genvar i, j;
    generate
        for (i = 0; i < N; i = i + 1) begin : row
            for (j = 0; j < N; j = j + 1) begin : col
                
                // Connection Logic: Drive from external or from neighbor
                assign h_wire[i][j] = (j == 0) ? row_in[i] : h_wire[i][j-1];
                assign v_wire[i][j] = (i == 0) ? col_in[j] : v_wire[i-1][j];

                mac_8bit cell (
                    .clk(clk), .rst_n(rst_n), .en(en),
                    .act_in(h_wire[i][j]),
                    .weight_in(v_wire[i][j]),
                    .act_out(),    // Future expansion
                    .weight_out(), // Future expansion
                    .acc_out(result[i][j])
                );
            end
        end
    endgenerate
endmodule