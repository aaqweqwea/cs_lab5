module mux8_en(data, sel, en, q);
    input [7:0] data;
    input [2:0] sel;
    input en;
    output q;

    assign q = (en == 1'b0) ? data[sel] : 1'bz;
endmodule
