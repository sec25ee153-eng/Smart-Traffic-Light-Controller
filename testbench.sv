`timescale 1ns/1ps

module traffic_light_controller_tb;

    reg clk;
    reg reset;

    wire roadA_red;
    wire roadA_yellow;
    wire roadA_green;

    wire roadB_red;
    wire roadB_yellow;
    wire roadB_green;

    // Instantiate the design
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .roadA_red(roadA_red),
        .roadA_yellow(roadA_yellow),
        .roadA_green(roadA_green),
        .roadB_red(roadB_red),
        .roadB_yellow(roadB_yellow),
        .roadB_green(roadB_green)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, traffic_light_controller_tb);

        $monitor("Time=%0t | Road A: R=%b Y=%b G=%b | Road B: R=%b Y=%b G=%b",
                 $time,
                 roadA_red, roadA_yellow, roadA_green,
                 roadB_red, roadB_yellow, roadB_green);

        reset = 1;
        #12;
        reset = 0;

        #600;

        $finish;
    end

endmodule
