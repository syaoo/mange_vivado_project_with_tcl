`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/08/24 12:52:15
// Design Name: 
// Module Name: rgb2gray
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module rgb2gray(
    input  clk,
    input  rst_n,
    input  [23:0] idata,
    output [23:0] odata
);

    reg [15:0] y_tmp;
    reg [15:0] y_tmp0;
    reg [15:0] y_tmp1;
    reg [15:0] y_tmp2;

    assign r = idata[23:16];
    assign g = idata[15:8];
    assign b = idata[7:0];

// 乘法1
            // 计算亮度(Y)
            //y_tmp <= (77 * r + 150 * g + 29 * b);
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            y_tmp0 <= 0;
        end
        else begin
            // 计算亮度(Y)
            y_tmp0 <= (77 * r);
        end
    end
// 乘法2
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            y_tmp1 <= 0;
        end
        else begin
            // 计算亮度(Y)
            y_tmp1 <= 150 * g;
        end
    end
// 乘法3
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            y_tmp2 <= 0;
        end
        else begin
            // 计算亮度(Y)
            y_tmp2 <= (29 * b);
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            y_tmp <= 0;
        end
        else begin
            // 计算亮度(Y)
            y_tmp <= y_tmp0 + y_tmp1 + y_tmp2;
        end
    end
    assign odata = {y_tmp[15:8],y_tmp[15:8],y_tmp[15:8]};
endmodule