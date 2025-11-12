module head1 (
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
parameter delay = 25_000_000;
parameter H_Addr = 640,V_Addr = 480;

reg[15:0] data_reg;
assign  data_rgb = data_reg;


reg [26:0] cnt;
reg[9:0] size_x[8:0];
reg[9:0] size_y[8:0];
reg [7:0] num;

always@(posedge sysclk )
if(!rst_n)
    cnt<=0;
else if(cnt == delay -1)
    cnt<=0;
else
    cnt<=cnt+1;


always@(posedge sysclk )
if(!rst_n) begin
    size_x[0]<=SIZE*2;
    size_y[0]<=SIZE*2;

    size_x[1]<=0;
    size_x[2]<=0;
    size_x[3]<=0;
    size_x[4]<=0;
    size_x[5]<=0;
    size_x[6]<=0;
    size_x[7]<=0;
    size_x[8]<=0;

    size_y[1]<=0;
    size_y[2]<=0;
    size_y[3]<=0;
    size_y[4]<=0;
    size_y[5]<=0;
    size_y[6]<=0;
    size_y[7]<=0;
    size_y[8]<=0;
end
else 
 if(size_x[0] == apple_X&&size_y[0] == apple_Y)begin
    if(up)begin
        if(size_y[0]<=SIZE)
            size_y[0] <=V_Addr - SIZE*2;
        else
            size_y[0]<=size_y[0] - SIZE; 
    end
    else if(down)begin
        if(size_y[0]>=V_Addr - SIZE*2)
            size_y[0] <=SIZE;
        else
            size_y[0]<=size_y[0] + SIZE; 
    end
    else  if(left)begin
        if(size_x[0]<=SIZE)
            size_x[0] <=H_Addr - SIZE*2;
        else
            size_x[0]<=size_x[0] - SIZE; 
    end
    else  if(right)begin
        if(size_x[0]>=H_Addr - SIZE*2)
            size_x[0] <=SIZE;
        else
            size_x[0]<=size_x[0] + SIZE; 
    end
    size_x[1]<=size_x[0];
    size_x[2]<=size_x[1];
    size_x[3]<=size_x[2];
    size_x[4]<=size_x[3];
    size_x[5]<=size_x[4];
    size_x[6]<=size_x[5];
    size_x[7]<=size_x[6];

    size_y[1]<=size_y[0];
    size_y[2]<=size_y[1];
    size_y[3]<=size_y[2];
    size_y[4]<=size_y[3];
    size_y[5]<=size_y[4];
    size_y[6]<=size_y[5];
    size_y[7]<=size_y[6];
end
else if(cnt == delay - 1) begin
    if(up)begin
        if(size_y[0]<=SIZE)
            size_y[0] <=V_Addr - SIZE*2;
        else
            size_y[0]<=size_y[0] - SIZE; 
    end
    else if(down)begin
        if(size_y[0]>=V_Addr - SIZE*2)
            size_y[0] <=SIZE;
        else
            size_y[0]<=size_y[0] + SIZE; 
    end
    else  if(left)begin
        if(size_x[0]<=SIZE)
            size_x[0] <=H_Addr - SIZE*2;
        else
            size_x[0]<=size_x[0] - SIZE; 
    end
    else  if(right)begin
        if(size_x[0]>=H_Addr - SIZE*2)
            size_x[0] <=SIZE;
        else
            size_x[0]<=size_x[0] + SIZE; 
    end
    size_x[1]<=size_x[0];
    size_x[2]<=size_x[1];
    size_x[3]<=size_x[2];
    size_x[4]<=size_x[3];
    size_x[5]<=size_x[4];
    size_x[6]<=size_x[5];
    size_x[7]<=size_x[6];

    size_y[1]<=size_y[0];
    size_y[2]<=size_y[1];
    size_y[3]<=size_y[2];
    size_y[4]<=size_y[3];
    size_y[5]<=size_y[4];
    size_y[6]<=size_y[5];
    size_y[7]<=size_y[6];
end
    
 else
begin
    size_x[num]<= 0;//H_Addr - 1;
    size_y[num]<= 0;//V_Addr - 1;
end




always@(posedge sysclk )
if(!rst_n)
    updata_apple<=0;
else if(size_x[0] == apple_X&&size_y[0] == apple_Y)
    updata_apple<=1;
else
    updata_apple<=0;
    
always@(posedge sysclk )
if(!rst_n)
    num<=1;
else if(updata_apple)begin
    if(num == 8)
        num<=num;
    else
        num<=num +1;
end

wire [7:0]flag;
assign flag[0] = (X>=size_x[0]&& X<size_x[0] + SIZE&&Y>=size_y[0]&&Y<size_y[0]+SIZE)?1:0;
assign flag[1] = (X>=size_x[1]&& X<size_x[1] + SIZE&&Y>=size_y[1]&&Y<size_y[1]+SIZE)?1:0;
assign flag[2] = (X>=size_x[2]&& X<size_x[2] + SIZE&&Y>=size_y[2]&&Y<size_y[2]+SIZE)?1:0;
assign flag[3] = (X>=size_x[3]&& X<size_x[3] + SIZE&&Y>=size_y[3]&&Y<size_y[3]+SIZE)?1:0;
assign flag[4] = (X>=size_x[4]&& X<size_x[4] + SIZE&&Y>=size_y[4]&&Y<size_y[4]+SIZE)?1:0;
assign flag[5] = (X>=size_x[5]&& X<size_x[5] + SIZE&&Y>=size_y[5]&&Y<size_y[5]+SIZE)?1:0;
assign flag[6] = (X>=size_x[6]&& X<size_x[6] + SIZE&&Y>=size_y[6]&&Y<size_y[6]+SIZE)?1:0;
assign flag[7] = (X>=size_x[7]&& X<size_x[7] + SIZE&&Y>=size_y[7]&&Y<size_y[7]+SIZE)?1:0;

reg state;


always@(posedge sysclk )
if(!rst_n)
    state<=0;
else case (num)
    0:state<=flag[0];
    1:state<=flag[0] || flag[1];
    2:state<=flag[0] || flag[1]||flag[2];
    3:state<=flag[0] || flag[1]||flag[2]||flag[3];
    4:state<=flag[0] || flag[1]||flag[2]||flag[3]||flag[4];
    5:state<=flag[0] || flag[1]||flag[2]||flag[3]||flag[4]||flag[5];
    6:state<=flag[0] || flag[1]||flag[2]||flag[3]||flag[4]||flag[5]||flag[6];
    7:state<=flag[0] || flag[1]||flag[2]||flag[3]||flag[4]||flag[5]||flag[6]||flag[7];
    default: state<=0;
endcase
//
always@(posedge sysclk )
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