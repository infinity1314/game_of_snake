module key_filter(//模块名和文件名保持一致
    //输入输出端口定义
    input           sysclk     ,//时钟信号
    input           rst_n   ,//复位信号 低有效
    input           key_in  ,//输入未消抖的按键信号
    output  reg     key_flag //输出消抖后脉冲信号
);

localparam  TIME_20MS = 1000_000;//50MHz系统时钟下，计数20ms需要多少个时钟周期

reg     [2:0]   key_r   ;//打三拍
wire            n_edge  ;
reg     [19:0]  cnt_delay;
wire            add_cnt_delay;//计数器的加一条件
wire            end_cnt_delay;//计数器的结束计数条件
reg             flag;//计数器加一的指示信号

//打三拍+边沿检测
always @(posedge sysclk or negedge rst_n)begin 
    if(rst_n==0)
        key_r <= 3'b111;
    else begin
        //key_r <= {key_r[1:0],key_in};
        key_r[0] <= key_in;
        key_r[1] <= key_r[0];
        key_r[2] <= key_r[1];
    end 
end 

assign n_edge = ~key_r[1] & key_r[2];//下降沿检测；assign语句中赋值的信号必须定义成wire类型

//20ms延时计数器
always @(posedge sysclk or negedge rst_n)begin 
    if(!rst_n)
        cnt_delay <= 'd0;
    else if(add_cnt_delay)begin 
        if(end_cnt_delay)
            cnt_delay <= 'd0;
        else 
            cnt_delay <= cnt_delay + 1'b1;
    end 
    //else 
    //    cnt_delay <= cnt_delay;
end 

assign add_cnt_delay = flag;
assign end_cnt_delay = add_cnt_delay && cnt_delay == TIME_20MS - 1;

//flag
always @(posedge sysclk or negedge rst_n)begin 
    if(!rst_n)
        flag <= 1'b0;
    else if(n_edge)
        flag <= 1'b1;
    else if(end_cnt_delay)
        flag <= 1'b0;
end 

//key_flag 
always @(posedge sysclk or negedge rst_n)begin 
    if(!rst_n)
        key_flag <= 1'b0;
    else if(end_cnt_delay)
        key_flag <= ~key_r[2];
    else 
        key_flag <= 1'b0;
end

endmodule 