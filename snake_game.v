module snake_game #(
    parameter GRID_SIZE = 16
)(
    input  wire       clk,
    input  wire       reset,
    input  wire       up,
    input  wire       down,
    input  wire       left,
    input  wire       right,

    output reg [3:0]  snake_x,
    output reg [3:0]  snake_y,
    output reg [3:0]  food_x,
    output reg [3:0]  food_y,
    output reg [7:0]  score,
    output reg        game_over
);

    localparam UP    = 2'd0;
    localparam DOWN  = 2'd1;
    localparam LEFT  = 2'd2;
    localparam RIGHT = 2'd3;

    reg [1:0] direction;
    reg [15:0] move_counter;

    localparam MOVE_DELAY = 16'd5000;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            snake_x     <= 4'd8;
            snake_y     <= 4'd8;

            food_x      <= 4'd12;
            food_y      <= 4'd8;

            score       <= 8'd0;
            direction   <= RIGHT;
            move_counter <= 16'd0;
            game_over   <= 1'b0;
        end
        else if (!game_over) begin

            // Direction control
            if (up)
                direction <= UP;
            else if (down)
                direction <= DOWN;
            else if (left)
                direction <= LEFT;
            else if (right)
                direction <= RIGHT;

            // Movement clock
            if (move_counter < MOVE_DELAY)
                move_counter <= move_counter + 1'b1;
            else begin
                move_counter <= 16'd0;

                // Move snake
                case (direction)

                    UP: begin
                        if (snake_y == 0)
                            game_over <= 1'b1;
                        else
                            snake_y <= snake_y - 1'b1;
                    end

                    DOWN: begin
                        if (snake_y == GRID_SIZE-1)
                            game_over <= 1'b1;
                        else
                            snake_y <= snake_y + 1'b1;
                    end

                    LEFT: begin
                        if (snake_x == 0)
                            game_over <= 1'b1;
                        else
                            snake_x <= snake_x - 1'b1;
                    end

                    RIGHT: begin
                        if (snake_x == GRID_SIZE-1)
                            game_over <= 1'b1;
                        else
                            snake_x <= snake_x + 1'b1;
                    end

                endcase

                // Food collision
                if ((snake_x == food_x) &&
                    (snake_y == food_y)) begin

                    score <= score + 1'b1;

                    // Simple new food position
                    food_x <= (food_x + 4'd3) % GRID_SIZE;
                    food_y <= (food_y + 4'd5) % GRID_SIZE;
                end
            end
        end
    end

endmodule