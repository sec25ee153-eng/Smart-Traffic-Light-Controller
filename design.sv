module traffic_light_controller (
    input wire clk,
    input wire reset,

    output reg roadA_red,
    output reg roadA_yellow,
    output reg roadA_green,

    output reg roadB_red,
    output reg roadB_yellow,
    output reg roadB_green
);

    localparam [1:0] S0 = 2'b00;
    localparam [1:0] S1 = 2'b01;
    localparam [1:0] S2 = 2'b10;
    localparam [1:0] S3 = 2'b11;

    localparam GREEN_TIME = 10;
    localparam YELLOW_TIME = 3;

    reg [1:0] state;
    reg [3:0] timer;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= S0;
            timer <= 4'd0;
        end else begin
            case (state)
                S0: if (timer == GREEN_TIME - 1) begin
                    state <= S1;
                    timer <= 4'd0;
                end else timer <= timer + 1'b1;

                S1: if (timer == YELLOW_TIME - 1) begin
                    state <= S2;
                    timer <= 4'd0;
                end else timer <= timer + 1'b1;

                S2: if (timer == GREEN_TIME - 1) begin
                    state <= S3;
                    timer <= 4'd0;
                end else timer <= timer + 1'b1;

                S3: if (timer == YELLOW_TIME - 1) begin
                    state <= S0;
                    timer <= 4'd0;
                end else timer <= timer + 1'b1;

                default: begin
                    state <= S0;
                    timer <= 4'd0;
                end
            endcase
        end
    end

    always @(*) begin
        roadA_red = 0;
        roadA_yellow = 0;
        roadA_green = 0;
        roadB_red = 0;
        roadB_yellow = 0;
        roadB_green = 0;

        case (state)
            S0: begin
                roadA_green = 1;
                roadB_red = 1;
            end
            S1: begin
                roadA_yellow = 1;
                roadB_red = 1;
            end
            S2: begin
                roadA_red = 1;
                roadB_green = 1;
            end
            S3: begin
                roadA_red = 1;
                roadB_yellow = 1;
            end
            default: begin
                roadA_red = 1;
                roadB_red = 1;
            end
        endcase
    end

endmodule
