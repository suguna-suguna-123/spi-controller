module spi_controller (
    input        clk,
    input        reset,
    input        start,
    input  [7:0]  data_in,

    output reg [7:0] data_out,
    output reg       busy,
    output reg       done,

    output reg       spi_clk,
    output reg       mosi,
    input            miso,
    output reg       cs
);

reg [7:0] tx_reg;
reg [7:0] rx_reg;
reg [2:0] bit_count;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        tx_reg    <= 8'b0;
        rx_reg    <= 8'b0;
        bit_count <= 3'b0;
        data_out  <= 8'b0;
        busy      <= 1'b0;
        done      <= 1'b0;
        spi_clk   <= 1'b0;
        mosi      <= 1'b0;
        cs        <= 1'b1;
    end
    else begin
        done <= 1'b0;

        if (start && !busy) begin
            tx_reg    <= data_in;
            rx_reg    <= 8'b0;
            bit_count <= 3'd0;
            busy      <= 1'b1;
            cs        <= 1'b0;
            spi_clk   <= 1'b0;
            mosi      <= data_in[7];
        end

        else if (busy) begin

            if (spi_clk == 1'b0) begin
                // Rising edge: sample MISO
                spi_clk <= 1'b1;
                rx_reg  <= {rx_reg[6:0], miso};
            end

            else begin
                // Falling edge: change MOSI
                spi_clk <= 1'b0;

                if (bit_count == 3'd7) begin
                    busy     <= 1'b0;
                    done     <= 1'b1;
                    cs       <= 1'b1;
                    data_out <= {rx_reg[6:0], miso};
                    mosi     <= 1'b0;
                end
                else begin
                    bit_count <= bit_count + 1'b1;
                    tx_reg    <= {tx_reg[6:0], 1'b0};
                    mosi      <= tx_reg[6];
                end
            end
        end
    end
end

endmodule