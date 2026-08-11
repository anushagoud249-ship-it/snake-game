`timescale 1ns/1ps

module snake_game_tb;

    reg clk;
    reg reset;

    reg up;
    reg down;
    reg left;
    reg right;

    wire [3:0] snake_x;
    wire [3:0] snake_y;
    wire [3:0] food_x;
    wire [3:0] food_y;

    wire [7:0] score;
    wire game_over;

    snake_game uut (
        .clk(clk),
        .reset(reset),
        .up(up),
        .down(down),
        .left(left),
        .right(right),
        .snake_x(snake_x),
        .snake_y(snake_y),
        .food_x(food_x),
        .food_y(food_y),
        .score(score),
        .game_over(game_over)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        $dumpfile("snake_game.vcd");
        $dumpvars(0, snake_game_tb);

        clk   = 0;
        reset = 1;

        up    = 0;
        down  = 0;
        left  = 0;
        right = 0;

        #20;

        reset = 0;

        // Move right
        right = 1;
        #100;

        // Move down
        right = 0;
        down = 1;
        #100;

        // Move left
        down = 0;
        left = 1;
        #100;

        // Move up
        left = 0;
        up = 1;
        #100;

        // Stop inputs
        up = 0;

        #100;

        $finish;
    end

    initial begin
        $monitor(
            "Time=%0t | X=%d | Y=%d | FoodX=%d | FoodY=%d | Score=%d | GameOver=%b",
            $time,
            snake_x,
            snake_y,
            food_x,
            food_y,
            score,
            game_over
        );
    end

endmodule