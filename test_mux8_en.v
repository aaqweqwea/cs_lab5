`timescale 1ns/1ps

module test_mux8_en;
    reg [7:0] data;
    reg [2:0] sel;
    reg en;
    wire q;

    integer i;

    mux8_en dut(data, sel, en, q);

    initial begin
        $display("Time\tEN\tSEL\tDATA\t\tQ");
        $monitor("%0t\t%b\t%b\t%b\t%b", $time, en, sel, data, q);

        en = 1'b0;
        data = 8'b10101010;
        sel = 3'b000;

        for (i = 0; i < 8; i = i + 1) begin
            sel = i;
            #20;
        end

        data = 8'b01010101;

        for (i = 0; i < 8; i = i + 1) begin
            sel = i;
            #20;
        end

        en = 1'b1;
        sel = 3'b000;
        #20;

        sel = 3'b111;
        #20;

        $finish;
    end
endmodule
