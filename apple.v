module apple(
    input    wire        sysclk           ,
    input    wire        rst_n            ,
    input    wire        updata_apple     ,    
    output   reg [9:0]  apple_X          ,
    output   reg [9:0]  apple_Y                         
);
parameter H_Addr = 640 ,V_Addr = 480 , SIZE = 40;


reg [15:0] count_x,count_y;//
reg [9:0]   apple_X_r,apple_Y_r;


always@(posedge sysclk )
if(!rst_n)
    count_x<=16'h1234;
else
    count_x<={count_x[14:0],count_x[15]^count_x[13]^count_x[10]^count_x[8]};

always@(posedge sysclk )
if(!rst_n)
    count_y<=16'h9876;
else
    count_y<={count_y[14:0],count_y[14]^count_y[12]^count_y[9]^count_y[7]};


always@(posedge sysclk )
if(!rst_n) begin
    apple_X_r<=SIZE*4;
    apple_Y_r<=SIZE*5;
end
else if(updata_apple)begin
        if(count_x >SIZE)
            apple_X_r<=(count_x%(H_Addr -SIZE*2))/40*40;
        else
            apple_X_r<=SIZE;

        if(count_y>SIZE)
            apple_Y_r<=(count_y%(V_Addr -SIZE*2))/40*40;
        else
            apple_Y_r<=SIZE; 
    end

// assign  apple_X = apple_X_r;
// assign  apple_Y = apple_Y_r;


always@(posedge sysclk )
if(!rst_n)begin
    apple_X<=0;
    apple_Y<=0;
end
else begin
    if(apple_X_r<SIZE)    
        apple_X<=SIZE;
    else
        apple_X<=apple_X_r;
        
    if(apple_Y_r<SIZE)
        apple_Y<=SIZE;
    else
        apple_Y<=apple_Y_r;
end
endmodule