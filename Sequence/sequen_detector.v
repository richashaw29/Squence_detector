module seq_detector (
    input clk, reset, x,
    output reg z
);

    reg [2:0] state, next_state;

    parameter S0=0, S1=1, S2=2, S3=3, S4=4;

    // Next state logic
    always @(*) begin
        case(state)
            S0: next_state = x ? S1 : S0;
            S1: next_state = x ? S1 : S2;
            S2: next_state = x ? S3 : S0;
            S3: next_state = x ? S4 : S2;
            S4: next_state = x ? S1 : S2;
            default: next_state = S0;
        endcase
    end

    // State register
    always @(posedge clk or posedge reset) begin
        if(reset)
            state <= S0;
        else
            state <= next_state;
    end

    // Output logic (Moore FSM)
    always @(*) begin
        z = (state == S4);
    end
endmodule
