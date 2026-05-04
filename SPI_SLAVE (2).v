module spi_slave (
input wire clk ,
input wire rst ,
input wire SS_n ,
input wire MOSI ,
input wire [7:0] tx_data ,
input wire  tx_valid ,
output reg [9:0] rx_data,
output reg rx_valid,
output reg MISO 
);

parameter IDLE = 3'b000;
parameter CHK_CMD =3'b001 ;
parameter WRITE = 3'b010;
parameter READ_ADD = 3'b011;
parameter READ_DATA = 3'b100 ;

reg [2:0] next_state , current_state;
reg rd_addr;
reg [3:0] cntr;
reg [3:0] cntr2;

always @ (posedge clk ) begin
    if(!rst)
    current_state <= IDLE;
    else
    current_state <= next_state;
end

always @(*) begin

    case (current_state)
       IDLE : begin
        if (!SS_n) next_state = CHK_CMD;
        else next_state = IDLE;
       end 
       
       CHK_CMD : begin
        if (SS_n) next_state = IDLE;
        else begin
                if (!MOSI) next_state = WRITE;
                else if (!rd_addr) next_state = READ_ADD;
                else next_state = READ_DATA;
             end 
        
       end

       WRITE : next_state = (SS_n) ? IDLE :WRITE;
       READ_ADD : next_state = (SS_n) ? IDLE :READ_ADD;
       READ_DATA : next_state = (SS_n) ? IDLE :READ_DATA;
        default: next_state = IDLE;
    endcase

end


always @(posedge clk) begin

if (!rst) begin
    cntr <=4'b0;
    cntr2 <=0;
    rx_data <=10'b0;
    rx_valid <= 1'b0;
    MISO <= 1'b0;
    rd_addr <= 1'b0;
end  

else begin

    if (SS_n) begin
        cntr <= 4'd11;
        rx_data <=10'b0;
        rx_valid <= 1'b0;
        MISO <= 1'b0;
        end
        
    else begin
        case (current_state)
            IDLE : begin
            cntr <= 4'd11;
            rx_data <=10'b0;
            cntr2 <=0;
            rx_valid <= 1'b0;  
            MISO <= 1'b0;  
            end 

            CHK_CMD : begin
                    cntr <= cntr - 1 ;
            end

            WRITE : begin
                if (cntr > 0) begin
                    rx_data <= {rx_data [8:0] , MOSI };
                    cntr <= cntr - 1 ;
                    rx_valid <= 1'b0;
                end
                else if (rx_valid == 1'b0) rx_valid <=1'b1;

                else begin
                    rx_valid <= 1'b0;
                end
            end

            READ_ADD : begin

                 if (cntr > 0) begin
                    rx_data <= {rx_data [8:0] , MOSI };
                    cntr <= cntr - 1 ;
                    rx_valid <= 1'b0;
                end
                else if (rx_valid == 1'b0) begin
                   rx_valid <=1'b1; 
                   rd_addr <= 1'b1;
                end 

                else begin
                    rx_valid <= 1'b0;
                end
                
            end

            READ_DATA : begin
                

                if (cntr > 0) begin
                    rx_data <= {rx_data [8:0] , MOSI };
                    cntr <= cntr - 1 ;
                    rx_valid <= 1'b0;
                end
                else if(tx_valid==0) begin
                   rx_valid <=1'b1; 
                   rd_addr <= 1'b0;
                end 

                else  begin
                    
                    if(cntr2<8)
                    begin
                        
                       MISO<=tx_data[cntr2];
                       cntr2<= cntr2+1;
                
                    end
                end


            end

        endcase
    end
end
end
endmodule