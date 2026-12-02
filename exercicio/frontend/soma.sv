
module soma (
   soma_if.DUT s_if
);

    always_ff @(posedge s_if.clk or negedge s_if.rst_n) begin
        if (!s_if.rst_n) begin
            s_if.result <= 8'b0;
            s_if.carry_o <= 1'b0;
        end else begin
            {s_if.carry_o, s_if.result} <= s_if.a + s_if.b;
        end
    end

endmodule
