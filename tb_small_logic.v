`timescale 1ns/1ps
module tb_small_logic;
    reg reset, enable, input_a, input_b;
    wire output_y;

    small_logic dut(.reset(reset),.enable(enable),
                    .input_a(input_a),.input_b(input_b),
                    .output_y(output_y));

    task check;
        input [8*32-1:0] id;
        input exp;
        begin
            #1;
            $display("%0s reset=%b enable=%b a=%b b=%b expected=%b observed=%b match=%s",
                     id, reset, enable, input_a, input_b, exp, output_y,
                     (output_y === exp) ? "PASS" : "FAIL");
        end
    endtask

    initial begin
        reset=0; enable=1; input_a=1; input_b=1; check("T01", 1'b1);
        reset=0; enable=1; input_a=1'bx; input_b=1; check("T02", 1'bx);
        reset=0; enable=1'bx; input_a=1; input_b=1; check("T03", 1'bx);
        $finish;
    end
endmodule
