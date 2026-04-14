import uvm_pkg::*;
import alu_tb_pkg::*;

module tb_top;
    logic clk = 0;
    always #5 clk = ~clk;

    alu_if alu_if_inst(clk);
    alu dut (.a(alu_if_inst.a), .b(alu_if_inst.b), .op(alu_if_inst.op), .result(alu_if_inst.result));

    initial begin
        uvm_config_db#(virtual alu_if)::set(null, "uvm_test_top.env.agent", "vif", alu_if_inst);
        run_test();
    end
endmodule
