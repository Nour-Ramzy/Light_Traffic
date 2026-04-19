module Traffic_light_controller (clk,rstn,NG,NY,NR,SG,SY,SR,WG,WY,WR,EG,EY,ER);

input clk,rstn;
output reg NG,NY,NR,SG,SY,SR,WG,WY,WR,EG,EY,ER; // led0 - led11

// new clock
wire one_second;

// next/current states
reg [1:0] cs,ns;

// internal timer
reg [3:0] timer_cnt;

// localparameter (states)
localparam NS_green = 2'b00 , NS_yollow = 2'b01 , EW_green = 2'b10 , Ew_yollow = 2'b11;

// clock divider
clock_divider DUT (
    .clk(clk),
    .rstn(rstn),
    .one_pulse_flag(one_second)
);

// state memory
always @(posedge one_second or negedge rstn) begin
    if (!rstn) begin
        cs <= NS_green;
    end
    else begin
        cs <= ns;
    end
end

// next state logic
always @(*) begin
    ns = NS_green;
    case(cs)
        NS_green: begin
            if(timer_cnt == 4'd9) begin
                ns = NS_yollow;
            end
            else begin
                ns = NS_green;
            end
        end

        NS_yollow: begin
            if(timer_cnt == 4'd2) begin
                ns = EW_green;
            end
            else begin
                ns = NS_yollow;
            end
        end

        EW_green: begin
            if(timer_cnt == 4'd9) begin
                ns = Ew_yollow;
            end
            else begin
                ns = EW_green;
            end
        end

        Ew_yollow: begin
            if(timer_cnt == 4'd2) begin
                ns = NS_green;
            end
            else begin
                ns = Ew_yollow;
            end
        end

        default: ns = NS_green;
    endcase
end

// output logic
always @(posedge one_second or negedge rstn) begin
    if (!rstn) begin
        timer_cnt <= 4'd0;

        NG = 1'b0; NY = 1'b0; NR = 1'b1;
        SG = 1'b0; SY = 1'b0; SR = 1'b1;
        EG = 1'b0; EY = 1'b0; ER = 1'b1;
        WG = 1'b0; WY = 1'b0; WR = 1'b1;   // ALL RED (default)
    end
    else begin
        case(cs)

            NS_green: begin
                if (timer_cnt < 4'd9) begin
                    timer_cnt <= timer_cnt + 1;

                    NG = 1'b1; NY = 1'b0; NR = 1'b0;
                    SG = 1'b1; SY = 1'b0; SR = 1'b0;
                    EG = 1'b0; EY = 1'b0; ER = 1'b1;
                    WG = 1'b0; WY = 1'b0; WR = 1'b1;
                end
                else begin
                    timer_cnt <= 0;
                end
            end

            NS_yollow: begin
                if (timer_cnt < 4'd2) begin
                    timer_cnt <= timer_cnt + 1;

                    NG = 1'b0; NY = 1'b1; NR = 1'b0;
                    SG = 1'b0; SY = 1'b1; SR = 1'b0;
                    EG = 1'b0; EY = 1'b0; ER = 1'b1;
                    WG = 1'b0; WY = 1'b0; WR = 1'b1;
                end
                else begin
                    timer_cnt <= 0;
                end
            end

            EW_green: begin
                if (timer_cnt < 4'd9) begin
                    timer_cnt <= timer_cnt + 1;

                    NG = 1'b0; NY = 1'b0; NR = 1'b1;
                    SG = 1'b0; SY = 1'b0; SR = 1'b1;
                    EG = 1'b1; EY = 1'b0; ER = 1'b0;
                    WG = 1'b1; WY = 1'b0; WR = 1'b0;
                end
                else begin
                    timer_cnt <= 0;
                end
            end

            Ew_yollow: begin
                if (timer_cnt < 4'd2) begin
                    timer_cnt <= timer_cnt + 1;

                    NG = 1'b0; NY = 1'b0; NR = 1'b1;
                    SG = 1'b0; SY = 1'b0; SR = 1'b1;
                    EG = 1'b0; EY = 1'b1; ER = 1'b0;
                    WG = 1'b0; WY = 1'b1; WR = 1'b0;
                end
                else begin
                    timer_cnt <= 0;
                end
            end

        endcase
    end
end

endmodule // Traffic_light_controller