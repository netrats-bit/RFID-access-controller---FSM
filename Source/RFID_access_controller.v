module RFID_access_controller(clk,reset,tag_valid,tag_id,unlock,denied,state_led);
    input clk;
    input reset;
    input tag_valid;
    input [7:0] tag_id;
    output reg unlock;
    output reg denied;
    output [2:0] state_led;
reg [2:0] state, next_state;
reg [7:0] stored_id;
reg [26:0] count;
reg slow_clk;
localparam IDLE           = 3'b000;
localparam READ_TAG       = 3'b001;
localparam CHECK_ID       = 3'b010;
localparam ACCESS_GRANTED = 3'b011;
localparam ACCESS_DENIED  = 3'b100;
always @(posedge clk or posedge reset)
begin
    if (reset)
    begin
        count <= 0;
        slow_clk <= 0;
    end
    else
    begin
        if (count == 49999999)
        begin
            count <= 0;
            slow_clk <= ~slow_clk;
        end
        else
            count <= count + 1;
    end
end
always @(posedge slow_clk or posedge reset)
begin
    if (reset)
    begin
        state <= IDLE;
        stored_id <= 0;
    end
    else
    begin
        state <= next_state;

        if (state == READ_TAG)
            stored_id <= tag_id;
    end
end
always @(*)
begin
    case (state)

        IDLE:
            if (tag_valid)
                next_state = READ_TAG;
            else
                next_state = IDLE;

        READ_TAG:
            next_state = CHECK_ID;

        CHECK_ID:
            if (stored_id == 8'hA5)
                next_state = ACCESS_GRANTED;
            else
                next_state = ACCESS_DENIED;

        ACCESS_GRANTED:
            next_state = IDLE;

        ACCESS_DENIED:
            next_state = IDLE;

        default:
            next_state = IDLE;

    endcase
end
always @(*)
begin
    unlock = 0;
    denied = 0;

    case (state)

        ACCESS_GRANTED:
            unlock = 1;

        ACCESS_DENIED:
            denied = 1;

    endcase
end
assign state_led = state;
endmodule
