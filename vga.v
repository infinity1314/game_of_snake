

module vga (
    input   wire    sysclk    ,
    input   wire    rst_n   ,
    output  wire    DE      ,
    output  wire    HSYNC   , // 行同步信号
    output  wire    VSYNC   , // 场同步信号
    output  wire  [9:0] X, // 新增行计数器输出
    output  wire  [9:0] Y  // 新增场计数器输出
);

reg [9:0] cnt_h,cnt_v;
// 时序参数保持不变
localparam H_Total =800,    // 行总像素点
           H_Addr  =640,    // 有效显示区域宽度
           H_Right =8  ,    // 右边框
           H_Front =8  ,    // 前沿
           H_Sync  =96 ,    // 行同步脉冲
           H_Back  =40 ,    // 后沿
           H_Left  =8  ;    // 左边框

localparam V_Total =525,    // 场总行数
           V_Addr  =480,    // 有效显示区域高度
           V_Bottom =8 ,    // 底边框
           V_Front =2  ,    // 前沿
           V_Sync  =2  ,    // 场同步脉冲
           V_Back  =25 ,    // 后沿
           V_Top  =8   ;    // 顶边框

// 移除原有的 cnt_h 和 cnt_v 的 reg 声明，改为输出端口

always@(posedge sysclk)
if(!rst_n)
    cnt_h <= 0;
else if(cnt_h == H_Total - 1)
    cnt_h <= 0;
else
    cnt_h <= cnt_h + 1;

always@(posedge sysclk)
if(!rst_n)
    cnt_v <= 0;
else if(cnt_h == H_Total - 1) begin
    if(cnt_v == V_Total - 1)
         cnt_v <= 0;
    else
        cnt_v <= cnt_v + 1;
end
else
    cnt_v <= cnt_v;

assign HSYNC = (cnt_h < H_Sync) ? 1 : 0;
assign VSYNC = (cnt_v < V_Sync) ? 1 : 0;
assign DE    = ((cnt_h >= H_Sync + H_Back + H_Left) && 
               (cnt_h < H_Sync + H_Back + H_Left + H_Addr) && 
               (cnt_v >= V_Sync + V_Back + V_Top) && 
               (cnt_v < V_Sync + V_Back + V_Top + V_Addr)) ? 1 : 0;



assign X = (DE)?(cnt_h - (H_Sync +H_Back + H_Left)) : 1'BZ;
assign Y = (DE)?(cnt_v - (V_Sync +V_Back + V_Top)): 1'BZ;

endmodule