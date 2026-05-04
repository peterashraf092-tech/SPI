module RAM#(parameter MEM_DEPTH = 256 , ADDR_SIZE = 8)(

    input[9:0] din,
    input rx_valid , clk ,rst,
    output reg [7:0] dout,
    output reg tx_valid

);

    reg [ADDR_SIZE-1:0] memory [MEM_DEPTH-1:0]; //2_D memory

    reg [ADDR_SIZE-1:0] wr_addr_reg;
    reg [ADDR_SIZE-1:0] rd_addr_reg;


    always@(posedge clk) begin

        if(!rst) begin
          dout<=8'b0;
          tx_valid<=1'b0;
          wr_addr_reg<=8'b0;
          rd_addr_reg<=8'b0;

        end
        else if (rx_valid)begin

            case(din[9:8])

        2'b00:begin
          wr_addr_reg<=din[7:0];
          tx_valid<=0;

        end

        2'b01:begin
          memory[wr_addr_reg] <= din[7:0];
          tx_valid<=0;

        end

        2'b10:begin
            rd_addr_reg<=din[7:0];
            tx_valid<=0;
        end

        2'b11:begin
            dout<=memory[rd_addr_reg];
            tx_valid<=1;
        end

        default: tx_valid <=1'b0;

        endcase
        end

                else
                        tx_valid<=1'b0;


        
    end

endmodule



