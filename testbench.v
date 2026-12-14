module testbench;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

// Instantiate the Digital Controller
digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin

    $display("SWYNEX TASK 2 - DIGITAL CONTROLLER");
    $display("----------------------------------");

    // Test 1: Normal operation
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;
    $display("Test 1: Expected=1, Observed=%b", output_y);

    // Test 2: Unknown input
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1'bx;
    #10;
    $display("Test 2: Expected=x, Observed=%b", output_y);

    // Test 3: High impedance input
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1'bz;
    #10;
    $display("Test 3: Expected=x, Observed=%b", output_y);

    // Test 4: Reset active
    reset = 1;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;
    $display("Test 4: Expected=0, Observed=%b", output_y);

    $display("----------------------------------");
    $display("Simulation completed.");

    $finish;
end

endmodule
