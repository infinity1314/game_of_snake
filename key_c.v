module key_c (
    input   wire    sysclk  ,
    input   wire    rst_n   ,
    input   wire    key_out1,
    input   wire    key_out2,
    input   wire    key_out3,
    input   wire    key_out4,
    output  reg     up      ,
    output  reg     down    ,
    output  reg     left    ,
    output  reg     right   
);
    



always@(posedge sysclk)
if(!rst_n)
    up<=0;
else   if(key_out1)
    up<=1;
else   if(key_out2||key_out3||key_out4)
    up<=0;
else
    up<=up;


always@(posedge sysclk)
if(!rst_n)
    down<=0;
else   if(key_out2)
    down<=1;
else   if(key_out1||key_out3||key_out4)
    down<=0;
else
    down<=down;


always@(posedge sysclk)
if(!rst_n)
    left<=0;
else   if(key_out3)
    left<=1;
else   if(key_out2||key_out1||key_out4)
    left<=0;
else
    left<=left;

always@(posedge sysclk)
if(!rst_n)
    right<=0;
else   if(key_out4)
    right<=1;
else   if(key_out2||key_out3||key_out1)
    right<=0;
else
    right<=right;


endmodule