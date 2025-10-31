//****************************************Copyright (c)***********************************//
//原子哥在线教学平台：www.yuanzige.com
//技术支持：www.openedv.com
//淘宝店铺：http://openedv.taobao.com 
//关注微信公众平台微信号："正点原子"，免费获取ZYNQ & FPGA & STM32 & LINUX资料。
//版权所有，盗版必究。
//Copyright(C) 正点原子 2018-2028
//All rights reserved                               
//----------------------------------------------------------------------------------------
// File name:           lcd_display
// Last modified Date:  2019/8/07 10:41:06
// Last Version:        V1.0
// Descriptions:        LCD显示模块
//----------------------------------------------------------------------------------------
// Created by:          正点原子
// Created date:        2019/8/07 10:41:06
// Version:             V1.0
// Descriptions:        The original version
//
//----------------------------------------------------------------------------------------
//****************************************************************************************//

module lcd_display(
    input                lcd_pclk,    //时钟
    input                rst_n,       //复位，低电平有效
    input        [10:0]  pixel_xpos,  //当前像素点横坐标
    input        [10:0]  pixel_ypos,  //当前像素点纵坐标  
    input        [10:0]  h_disp,      //LCD屏水平分辨率
    input        [10:0]  v_disp,      //LCD屏垂直分辨率       
    output  reg  [23:0]  pixel_data   //像素数据
    );

//parameter define  
parameter WHITE = 24'hFFFFFF;  //白色
parameter BLACK = 24'h000000;  //黑色
parameter RED   = 24'hFF0000;  //红色
parameter GREEN = 24'h00FF00;  //绿色
parameter BLUE  = 24'h0000FF;  //蓝色

//*****************************************************
//**                    main code
//*****************************************************

//根据当前像素点坐标指定当前像素点颜色数据，在屏幕上显示彩条
 wire    [23:0]  douta;
wire    [16:0]  addra;
reg     [16:0]  addra_reg;
always @(posedge lcd_pclk ) begin
    if (!rst_n)
        addra_reg <= 17'd0;
    else begin
        if((pixel_xpos >= 1) && (pixel_xpos <=480) &&(pixel_ypos >=1) &&(pixel_ypos <=272))addra_reg<=addra_reg+1;
        else begin
            if(pixel_ypos<=272)addra_reg<=addra_reg;
            else addra_reg<=17'd0;
        end
    end
end 
assign addra = addra_reg;
blk_mem_gen_0 blk_mem_gen_0_inst (
  .clka(lcd_pclk),    // input wire clka
  .ena(1'b1),      // input wire ena
 // .wea(wea),      // input wire [0 : 0] wea
  .addra(addra),  // input wire [16 : 0] addra
 // .dina(dina),    // input wire [23 : 0] dina
  .douta(douta)  // output wire [23 : 0] douta
);   
//*****************************************************
//**                    main code
//*****************************************************

//根据当前像素点坐标指定当前像素点颜色数据，在屏幕上显示彩条
always @(* ) begin

        if((pixel_xpos >= 1) && (pixel_xpos <=480) &&(pixel_ypos >=1) &&(pixel_ypos <=272))
            pixel_data <= douta;
         else 
            pixel_data <= BLACK;
    /*
        if((pixel_xpos >= 0) && (pixel_xpos < (H_DISP/5)*1))
            pixel_data <= WHITE;
        else if((pixel_xpos >= (H_DISP/5)*1) && (pixel_xpos < (H_DISP/5)*2))
            pixel_data <= BLACK;  
        else if((pixel_xpos >= (H_DISP/5)*2) && (pixel_xpos < (H_DISP/5)*3))
            pixel_data <= RED;  
        else if((pixel_xpos >= (H_DISP/5)*3) && (pixel_xpos < (H_DISP/5)*4))
            pixel_data <= GREEN;
        else 
            pixel_data <= BLUE;
            */
    end

endmodule
