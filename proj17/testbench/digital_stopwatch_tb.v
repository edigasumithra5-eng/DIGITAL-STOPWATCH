`timescale 1ns/1ps

module digital_stopwatch_tb;

reg clk;
reg reset;
reg start_stop;

wire [5:0] seconds;
wire [5:0] minutes;
wire running;


// Instantiate DUT

digital_stopwatch #(
    .CLK_DIV(10)
) uut (

    .clk(clk),
    .reset(reset),
    .start_stop(start_stop),

    .seconds(seconds),
    .minutes(minutes),
    .running(running)

);


// Clock generation
always #5 clk = ~clk;


initial begin

    // Initial conditions

    clk = 0;
    reset = 1;
    start_stop = 0;


    // -------------------------------
    // RESET
    // -------------------------------

    #20;

    reset = 0;


    // -------------------------------
    // START STOPWATCH
    // -------------------------------

    #10;

    start_stop = 1;
    #10;

    start_stop = 0;


    // Let stopwatch run

    #700;


    // -------------------------------
    // STOP STOPWATCH
    // -------------------------------

    start_stop = 1;
    #10;

    start_stop = 0;


    // Hold stopped state

    #100;


    // -------------------------------
    // START AGAIN
    // -------------------------------

    start_stop = 1;
    #10;

    start_stop = 0;


    #300;


    // -------------------------------
    // RESET
    // -------------------------------

    reset = 1;

    #20;

    reset = 0;


    #50;


    $display("Digital Stopwatch Simulation Completed");

    $finish;

end


// Monitor

initial begin

    $monitor(
        "Time=%0t | Running=%b | Minutes=%d | Seconds=%d",
        $time,
        running,
        minutes,
        seconds
    );

end

endmodule