`timescale 1ns/1ps

module spi_controller_tb;

reg clk;
reg reset;
reg start;
reg [7:0] data_in;
reg miso;

wire [7:0] data_out;
wire busy;
wire done;
wire spi_clk;
wire mosi;
wire cs;

reg [7:0] slave_data;
integer i;

spi_controller uut (
    .clk(clk),
    .reset(reset),
    .start(start),
    .data_in(data_in),
    .data_out(data_out),
    .busy(busy),
    .done(done),
    .spi_clk(spi_clk),
    .mosi(mosi),
    .miso(miso),
    .cs(cs)
);


always #5 clk = ~clk;


always @(negedge spi_clk or posedge cs) begin
    if (cs) begin
        slave_data <= 8'h3C;
        miso <= 1'b0;
    end
    else begin
        slave_data <= {slave_data[6:0], 1'b0};
        miso <= slave_data[6];
    end
end

initial begin

    $monitor("Time=%0t | CS=%b | SCLK=%b | MOSI=%b | MISO=%b | BUSY=%b | DONE=%b | DATA_OUT=%h",
             $time, cs, spi_clk, mosi, miso, busy, done, data_out);

    clk       = 1'b0;
    reset     = 1'b1;
    start     = 1'b0;
    data_in   = 8'hA5;
    miso      = 1'b0;
    slave_data = 8'h3C;

    #20;
    reset = 1'b0;

    #10;
    start = 1'b1;

    #10;
    start = 1'b0;

    wait(done);

    #20;

    $finish;
end

endmodule