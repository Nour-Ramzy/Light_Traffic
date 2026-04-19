module tb_traffic ();
//
reg clk, rstn;
wire NG,NY,NR,SG,SY,SR,WG,WY,WR,EG,EY,ER; 

Traffic_light_controller DUT (.*);

initial begin
    clk = 1'b0;
    forever #1 clk = ~clk;
end

initial begin
    rstn = 1'b0;
    @(negedge clk);
    rstn = 1'b1;

    repeat (1000000000) begin
        @(negedge clk);
    end

    $stop;
end

endmodule