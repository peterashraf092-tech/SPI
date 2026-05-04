/*
*   FILE : SPI_TOP_MOUDLE 
*/
module SPI_Wrapper #(
///////////// PARAMETERS ///////////// 
    parameter MEM_DEPTH = 256,
    parameter ADDR_SIZE = 8
) (
///////////// INPUTS ///////////// 
    input  wire MOSI,
    input  wire SS_n,
    input  wire clk,
    input  wire rst,

///////////// OUTPUTS ///////////// 
    output wire MISO
);
///////////// SIGNALS ///////////// 
    wire [9:0]din; 
    wire rx_valid;
    wire [7:0]tx_data;
    wire tx_valid;

///////////// SPI_SLAVE /////////////
spi_slave slave_1 (
    .clk (clk),
    .rst (rst),
    .SS_n (SS_n),
    .MOSI (MOSI),
    .tx_data (tx_data),
    .tx_valid (tx_valid),

    .rx_data (din),
    .rx_valid (rx_valid),
    .MISO (MISO)
);

///////////// RAM /////////////
RAM #(
    .MEM_DEPTH (MEM_DEPTH),
    .ADDR_SIZE (ADDR_SIZE)
) ram_1 (
    .din (din),
    .clk (clk),
    .rst (rst),
    .rx_valid (rx_valid),

    .dout (tx_data),
    .tx_valid (tx_valid)
);

endmodule
