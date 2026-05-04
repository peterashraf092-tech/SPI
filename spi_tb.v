module spi_tb ();


//inputs

reg mosi_tb;
reg ss_n_tb;
reg clk_tb;
reg rst_tb;

// output

wire miso_tb;

// signals

reg [7:0] address;
reg [7:0] data;

// integers

integer i;


// top module istantiation 

SPI_Wrapper dut ( .MOSI(mosi_tb) , .SS_n(ss_n_tb) , .clk(clk_tb) , .rst(rst_tb) , 
                .MISO(miso_tb)

);


 
 // clock generation 

initial begin

       clk_tb=0;
    forever begin
                  #5 clk_tb=~clk_tb;
            end

end



// tests

initial begin




// first reset test ( test 1)

rst_tb =0 ;
ss_n_tb=0;
mosi_tb=0;

@(negedge clk_tb) if(miso_tb==0) $display ("test 1 passed") ; else $display ("test 1 failed") ;



// seconed reset test ( test 2)


rst_tb =0;
ss_n_tb=1;
mosi_tb=0;

@(negedge clk_tb) if(miso_tb==0) $display ("test 2 passed") ; else $display("test 2 failed") ;




// third reset test ( test 3)


rst_tb =0;
ss_n_tb=1;
mosi_tb=1;

@(negedge clk_tb) if(miso_tb==0) $display ("test 3 passed") ; else $display("test 3 failed") ;




// fourth reset test ( test 4)


rst_tb =0;
ss_n_tb=0;
mosi_tb=1;

@(negedge clk_tb) if(miso_tb==0) $display ("test 4 passed") ; else $display("test 4 failed") ;





// testing write addres 



rst_tb =1;
ss_n_tb=0;
mosi_tb=1;
address= 8'b00111111;
data =8'b11110000;


@(negedge clk_tb) // go to check state 

mosi_tb=0;

@(negedge clk_tb) // telling the slave the operation that will take place which is wirte

mosi_tb =0;

repeat (2) @(negedge clk_tb) ; // write address operation msg


// sending the address
for(i=0; i<8 ; i=i+1 ) 
 begin

      mosi_tb=address[i];
      @(negedge clk_tb) ;


end


repeat (2) @(negedge clk_tb) ; // ram takes the data and checks for the operation and do it

ss_n_tb =1;
 @(negedge clk_tb) // ending the communication 





// testing write data 



rst_tb =1;
ss_n_tb=0;
mosi_tb=1;
address= 8'b00111111;
data =8'b11110000;


@(negedge clk_tb) // go to check state 

mosi_tb=0;

@(negedge clk_tb) // telling the slave the operation that will take place which is wirte

mosi_tb =0;

@(negedge clk_tb)  

mosi_tb = 1;

@(negedge clk_tb) // write data operation msg


// sending the data

for(i=0; i<8 ; i=i+1 ) 
 begin

      mosi_tb=data[i];
      @(negedge clk_tb) ;


end


repeat (2) @(negedge clk_tb) ; // ram takes the data and checks for the operation and do it

ss_n_tb =1;
@(negedge clk_tb) // ending the communication




// testing read address



rst_tb =1;
ss_n_tb=0;
mosi_tb=1;
address= 8'b00111111;
data =8'b11110000;


@(negedge clk_tb) // go to check state 

mosi_tb=1;

@(negedge clk_tb) // telling the slave the operation that will take place which is read

mosi_tb =1;

@(negedge clk_tb)  

mosi_tb = 0;

@(negedge clk_tb) // read address operation msg


// sending the address

for(i=0; i<8 ; i=i+1 ) 
 begin

      mosi_tb=address[i];
      @(negedge clk_tb) ;


end


repeat (2) @(negedge clk_tb) ; // ram takes the data and checks for the operation and do it

ss_n_tb =1; 
@(negedge clk_tb) // ending the communication






// testing read data



rst_tb =1;
ss_n_tb=0;
mosi_tb=1;
address= 8'b00111111;
data =8'b11110000;


@(negedge clk_tb) // go to check state 

mosi_tb=1;

@(negedge clk_tb) // telling the slave the operation that will take place which is read

mosi_tb =1;

@(negedge clk_tb)  

mosi_tb = 1;

@(negedge clk_tb) // read data operation msg


// sending dump data

for(i=0; i<8 ; i=i+1 ) 
 begin

      mosi_tb= data[i] ;
      @(negedge clk_tb) ;


end


repeat (3) @(negedge clk_tb) ; // ram takes the data and checks for the operation and do it



// sending the data
for(i=7; i>=0 ; i=i-1 ) 
 begin

       if(miso_tb== data[i]) $display ("test 5 passed") ; else $display("test 5 failed") ;
      @(negedge clk_tb);

end

ss_n_tb=1; 
@(negedge clk_tb)// ending communication




























// fifth reset test ( test 6)


rst_tb =0;
ss_n_tb=0;
mosi_tb=1;

@(negedge clk_tb) if(miso_tb==0) $display ("test 6 passed") ; else $display("test 6 failed") ;





// testing write addres 



rst_tb =1;
ss_n_tb=0;
mosi_tb=1;
address= 8'b11000101;
data =8'b00101110;


@(negedge clk_tb) // go to check state 

mosi_tb=0;

@(negedge clk_tb) // telling the slave the operation that will take place which is wirte

mosi_tb =0;

repeat (2) @(negedge clk_tb) ; // write address operation msg


// sending the address
for(i=0; i<8 ; i=i+1 ) 
 begin

      mosi_tb=address[i];
      @(negedge clk_tb) ;


end


repeat (2) @(negedge clk_tb) ; // ram takes the data and checks for the operation and do it

ss_n_tb =1;
 @(negedge clk_tb) // ending the communication 





// testing write data 



rst_tb =1;
ss_n_tb=0;
mosi_tb=1;
address= 8'b11000101;
data =8'b00101110;


@(negedge clk_tb) // go to check state 

mosi_tb=0;

@(negedge clk_tb) // telling the slave the operation that will take place which is wirte

mosi_tb =0;

@(negedge clk_tb)  

mosi_tb = 1;

@(negedge clk_tb) // write data operation msg


// sending the data

for(i=0; i<8 ; i=i+1 ) 
 begin

      mosi_tb=data[i];
      @(negedge clk_tb) ;


end


repeat (2) @(negedge clk_tb) ; // ram takes the data and checks for the operation and do it

ss_n_tb =1;
@(negedge clk_tb) // ending the communication




// testing read address



rst_tb =1;
ss_n_tb=0;
mosi_tb=1;
address= 8'b11000101;
data =8'b00101110;


@(negedge clk_tb) // go to check state 

mosi_tb=1;

@(negedge clk_tb) // telling the slave the operation that will take place which is read

mosi_tb =1;

@(negedge clk_tb)  

mosi_tb = 0;

@(negedge clk_tb) // read address operation msg


// sending the address

for(i=0; i<8 ; i=i+1 ) 
 begin

      mosi_tb=address[i];
      @(negedge clk_tb) ;


end


repeat (2) @(negedge clk_tb) ; // ram takes the data and checks for the operation and do it

ss_n_tb =1; 
@(negedge clk_tb) // ending the communication






// testing read data



rst_tb =1;
ss_n_tb=0;
mosi_tb=1;
address= 8'b11000101;
data =8'b00101110;


@(negedge clk_tb) // go to check state 

mosi_tb=1;

@(negedge clk_tb) // telling the slave the operation that will take place which is read

mosi_tb =1;

@(negedge clk_tb)  

mosi_tb = 1;

@(negedge clk_tb) // read data operation msg


// sending dump data

for(i=0; i<8 ; i=i+1 ) 
 begin

      mosi_tb= data[i] ;
      @(negedge clk_tb) ;


end


repeat (3) @(negedge clk_tb) ; // ram takes the data and checks for the operation and do it



// sending the data
for(i=7; i>=0 ; i=i-1 ) 
 begin

       if(miso_tb== data[i]) $display ("test 7 passed") ; else $display("test 7 failed") ;
      @(negedge clk_tb);

end

ss_n_tb=1; 
@(negedge clk_tb)// ending communication












// 10 randomized tests


repeat (10) begin





// reset test 


rst_tb =0;
ss_n_tb=0;
mosi_tb=1;

@(negedge clk_tb) if(miso_tb==0) $display ("test passed") ; else $display("test failed") ;





// testing write addres 



rst_tb =1;
ss_n_tb=0;
mosi_tb=1;
address= $random;
data = $random;


@(negedge clk_tb) // go to check state 

mosi_tb=0;

@(negedge clk_tb) // telling the slave the operation that will take place which is wirte

mosi_tb =0;

repeat (2) @(negedge clk_tb) ; // write address operation msg


// sending the address
for(i=0; i<8 ; i=i+1 ) 
 begin

      mosi_tb=address[i];
      @(negedge clk_tb) ;


end


repeat (2) @(negedge clk_tb) ; // ram takes the data and checks for the operation and do it

ss_n_tb =1;
 @(negedge clk_tb) // ending the communication 





// testing write data 



rst_tb =1;
ss_n_tb=0;
mosi_tb=1;



@(negedge clk_tb) // go to check state 

mosi_tb=0;

@(negedge clk_tb) // telling the slave the operation that will take place which is wirte

mosi_tb =0;

@(negedge clk_tb)  

mosi_tb = 1;

@(negedge clk_tb) // write data operation msg


// sending the data

for(i=0; i<8 ; i=i+1 ) 
 begin

      mosi_tb=data[i];
      @(negedge clk_tb) ;


end


repeat (2) @(negedge clk_tb) ; // ram takes the data and checks for the operation and do it

ss_n_tb =1;
@(negedge clk_tb) // ending the communication




// testing read address



rst_tb =1;
ss_n_tb=0;
mosi_tb=1;



@(negedge clk_tb) // go to check state 

mosi_tb=1;

@(negedge clk_tb) // telling the slave the operation that will take place which is read

mosi_tb =1;

@(negedge clk_tb)  

mosi_tb = 0;

@(negedge clk_tb) // read address operation msg


// sending the address

for(i=0; i<8 ; i=i+1 ) 
 begin

      mosi_tb=address[i];
      @(negedge clk_tb) ;


end


repeat (2) @(negedge clk_tb) ; // ram takes the data and checks for the operation and do it

ss_n_tb =1; 
@(negedge clk_tb) // ending the communication






// testing read data



rst_tb =1;
ss_n_tb=0;
mosi_tb=1;



@(negedge clk_tb) // go to check state 

mosi_tb=1;

@(negedge clk_tb) // telling the slave the operation that will take place which is read

mosi_tb =1;

@(negedge clk_tb)  

mosi_tb = 1;

@(negedge clk_tb) // read data operation msg


// sending dump data

for(i=0; i<8 ; i=i+1 ) 
 begin

      mosi_tb= data[i] ;
      @(negedge clk_tb) ;


end


repeat (3) @(negedge clk_tb) ; // ram takes the data and checks for the operation and do it



// sending the data
for(i=7; i>=0 ; i=i-1 ) 
 begin

       if(miso_tb== data[i]) $display ("test passed") ; else $display("test failed") ;
      @(negedge clk_tb);

end

ss_n_tb=1; 
@(negedge clk_tb) ;// ending communication








end





























$stop;

end







endmodule 