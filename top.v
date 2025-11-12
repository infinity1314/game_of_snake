module top (
    input   wire            sysclk,
    input   wire            rst_n,
    output  wire    [15:0]  data_rgb,
    output  wire            HSYNC,
    output  wire            VSYNC,
    input   wire    [3:0]   key_raw  // 原始按键输入 [上, 下, 左, 右]
);

wire locked;
wire pclk;   
wire DE;
wire [9:0] X;
wire [9:0] Y;
wire [3:0] key_filtered;  // 消抖后的按键信号
wire [9:0]  apple_X;
wire [9:0]  apple_Y;


wire updata_apple;

//key_c
wire    up   ;
wire    down ;
wire    left ;
wire    right;

pll1 pll_inst (
    .areset ( !rst_n ),
    .inclk0 ( sysclk ),
    .c0     ( pclk ),
    .locked ( locked )
);

vga vga_u(
    .sysclk ( pclk ),
    .rst_n  ( locked ),
    .DE     ( DE ),
    .HSYNC  ( HSYNC ),
    .VSYNC  ( VSYNC ),
    .X  ( X ),
    .Y  ( Y )
);

// 实例化四个按键消抖模块
key_filter key_filter_up(
    .sysclk ( pclk ),
    .rst_n  ( locked ),
    .key_in ( key_raw[0] ),  // 上
    .key_flag ( key_filtered[0] )
);

key_filter key_filter_down(
    .sysclk ( pclk ),
    .rst_n  ( locked ),
    .key_in ( key_raw[1] ),  // 下
    .key_flag ( key_filtered[1] )
);

key_filter key_filter_left(
    .sysclk ( pclk ),
    .rst_n  ( locked ),
    .key_in ( key_raw[2] ),  // 左
    .key_flag ( key_filtered[2] )
);

key_filter key_filter_right(
    .sysclk ( pclk ),
    .rst_n  ( locked ),
    .key_in ( key_raw[3] ),  // 右
    .key_flag ( key_filtered[3] )
);

key_c key_c_u(
    .    sysclk  (pclk  ),
    .    rst_n   (locked   ),
    .    key_out1(key_filtered[0]),
    .    key_out2(key_filtered[1]),
    .    key_out3(key_filtered[2]),
    .    key_out4(key_filtered[3]),
    .    up      (up      ),
    .    down    (down    ),
    .    left    (left    ),
    .    right   (right   )
);


apple apple_u(
    .  sysclk      (pclk        )    ,
    .  rst_n       (locked       )    ,
    .  updata_apple(updata_apple)    ,    
    .  apple_X     (apple_X     )    ,
    .  apple_Y     (apple_Y     )                    
);

head1 head1_u(
    . sysclk      (pclk        )     ,
    . rst_n       (locked       )     ,
    . X           (X           )     ,
    . Y           (Y           )     ,
    . DE          (DE          )     ,
    . apple_X     (apple_X     )     ,
    . up(up)                    ,
    . down(down)                    ,
    . left(left)                    ,
    . right(right)                  ,
    . apple_Y     (apple_Y     )     ,
    . updata_apple(updata_apple)     ,
    . data_rgb    (data_rgb    )     
);




endmodule