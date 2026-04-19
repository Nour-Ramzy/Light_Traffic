module clock_divider (clk, rstn, one_pulse_flag);
    input clk, rstn;
    output reg one_pulse_flag; 

    // counter 
    reg [26:0] counter;

    always @(posedge clk or negedge rstn) begin 
        if (!rstn) begin 
            counter <= 27'b0; 
            one_pulse_flag <= 1'b0; 
        end
        else begin 
            if (counter == 27'd999999999) begin 
                one_pulse_flag <= ~one_pulse_flag; 
                counter <= 27'd0; 
            end
            else begin 
                counter <= counter + 1; 
            end
        end
    end
endmodule //clock_divider 