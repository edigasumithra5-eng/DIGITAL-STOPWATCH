module digital_stopwatch #(
    parameter CLK_DIV = 10
)(
    input wire clk,
    input wire reset,
    input wire start_stop,

    output reg [5:0] seconds,
    output reg [5:0] minutes,
    output reg running
);

reg [31:0] clk_counter;

always @(posedge clk or posedge reset) begin

    if (reset) begin

        clk_counter <= 0;
        seconds     <= 0;
        minutes     <= 0;
        running     <= 0;

    end

    else begin

        // Start / Stop control
        if (start_stop) begin
            running <= ~running;
        end

        // Stopwatch counting
        if (running) begin

            if (clk_counter == CLK_DIV - 1) begin

                clk_counter <= 0;

                // Seconds
                if (seconds == 59) begin

                    seconds <= 0;

                    // Minutes
                    if (minutes == 59)
                        minutes <= 0;
                    else
                        minutes <= minutes + 1'b1;

                end

                else begin
                    seconds <= seconds + 1'b1;
                end

            end

            else begin
                clk_counter <= clk_counter + 1'b1;
            end

        end

        else begin
            clk_counter <= 0;
        end

    end

end

endmodule