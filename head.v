module head (
    input    wire        sysclk           ,
    input    wire        rst_n            ,
    input    wire [9:0]  X                ,
    input    wire [9:0]  Y                ,
    input    wire        DE               ,
    input    wire [9:0]  apple_X          ,
    input    wire        up,
    input    wire        down,
    input    wire        left,
    input    wire        right,
    input    wire [9:0]  apple_Y          ,
    output   reg         updata_apple     ,
    output   wire [15:0] data_rgb         
);

parameter SIZE = 40;
parameter delay = 25_000_00;
parameter H_Addr = 640,V_Addr = 480;

reg[15:0] data_reg;
assign  data_rgb = data_reg;


reg [26:0] cnt;
reg[9:0] size_x,size_y;


always@(posedge sysclk)
if(!rst_n)
    cnt<=0;
else if(cnt == delay -1)
    cnt<=0;
else
    cnt<=cnt+1;

always@(posedge sysclk)
if(rst_n)begin
    size_x<= SIZE*2;
    size_y<= SIZE*2;
end
else 
 if(size_x == apple_X&&size_y == apple_Y)begin
    if(up)begin
        if(size_y<=SIZE)
            size_y <=V_Addr - SIZE*2;
        else
            size_y<=size_y - SIZE; 
    end
    else if(down)begin
        if(size_y>=V_Addr - SIZE*2)
            size_y <=SIZE;
        else
            size_y<=size_y + SIZE; 
    end
    else  if(left)begin
        if(size_x<=SIZE)
            size_x <=H_Addr - SIZE*2;
        else
            size_x<=size_x - SIZE; 
    end
    else  if(right)begin
        if(size_x>=H_Addr - SIZE*2)
            size_x <=SIZE;
        else
            size_x<=size_x + SIZE; 
    end
end
else if(cnt == delay - 1) begin

    if(up)begin
        if(size_y<=SIZE)
            size_y <=V_Addr - SIZE*2;
        else
            size_y<=size_y - SIZE; 
    end
    else if(down)begin
        if(size_y>=V_Addr - SIZE*2)
            size_y <=SIZE;
        else
            size_y<=size_y + SIZE; 
    end
    else  if(left)begin
        if(size_x<=SIZE)
            size_x <=H_Addr - SIZE*2;
        else
            size_x<=size_x - SIZE; 
    end
    else  if(right)begin
        if(size_x>=H_Addr - SIZE*2)
            size_x <=SIZE;
        else
            size_x<=size_x + SIZE; 
    end
end
else
begin
    size_x<= H_Addr - 1;
    size_y<= V_Addr - 1;
end



//get apple
always@(posedge sysclk)
if(!rst_n)
    updata_apple<=0;
else if(size_x == apple_X&&size_y == apple_Y)
    updata_apple<=1;
else
    updata_apple<=0;

// always@(posedge sysclk)
// if(!rst_n)
//     num<=0;
// else if(updata_apple)begin
//     if(num == 8)
//         num<=8;
//     else
//         num<=num +1;
// end


wire flag;
assign flag = (X>=size_x&& X<size_x + SIZE&&Y>=size_y&&Y<size_y+SIZE)?1:0;

reg state;


always@(posedge sysclk)
if(!rst_n)
    state<=0;
else
    state <=flag;
//
always@(posedge sysclk)
if(!rst_n)
    data_reg<=0;
else if(DE) begin
    if((X<SIZE || X>H_Addr - SIZE) &&(Y<SIZE||Y>V_Addr - SIZE))
        data_reg<=0;
    else if(X>=apple_X &&X<SIZE + apple_X && Y>=apple_Y && Y< SIZE + apple_Y  )
        data_reg<=16'hf800;
    else if(state)
        data_reg<=16'h07e0;
    else
        data_reg<=16'hffff;
end
else
    data_reg<=0;



endmodule