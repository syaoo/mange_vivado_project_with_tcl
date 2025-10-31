// Y（亮度）= 0.299R + 0.587G + 0.114B
// Cb（蓝色色度）= -0.1687R - 0.3313G + 0.5B + 128
// Cr（红色色度）= 0.5R - 0.4187G - 0.0813B + 128
// 
// 
// 
// <<8
// Y（亮度）= 77R + 150G + 29B
// Cb（蓝色色度）= -43R - 85G + 128B + 32768
// Cr（红色色度）= 128R - 107G - 21B + 32768
//
// >>8

module rgb_to_grayscale (
    input  clk,
    input  rst_n,
    input  [23:0] idata,
    output [23:0] odata
);

    reg [15:0] y_tmp, cb_tmp, cr_tmp;
    reg [15:0] y_tmp0, cb_tmp0, cr_tmp0;
    reg [15:0] y_tmp1, cb_tmp1, cr_tmp1;
    reg [15:0] y_tmp2, cb_tmp2, cr_tmp2;

    wire [7:0] r;
    wire [7:0] g;
    wire [7:0] b;
    assign r = idata[23:16];
    assign g = idata[15:8];
    assign b = idata[7:0];

// 乘法1
            // 计算亮度(Y)
            //y_tmp <= (77 * r + 150 * g + 29 * b);

            // 计算蓝色色度(Cb)
            //cb_tmp <= ((-43 * r) + (-85 * g) + 128 * b + 32768);

            // 计算红色色度(Cr)
            //cr_tmp <= ((128 * r) + (-107 * g) + (-21 * b) + 32768);
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            y_tmp0 <= 0;
            cb_tmp0 <= 0;
            cr_tmp0 <= 0;
        end
        else begin
            // 计算亮度(Y)
            y_tmp0 <= (77 * r);
            // 计算蓝色色度(Cb)
            cb_tmp0 <= (43 * r);
            // 计算红色色度(Cr)
            cr_tmp0 <= (128 * r);
        end
    end
// 乘法2
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            y_tmp1 <= 0;
            cb_tmp1 <= 0;
            cr_tmp1 <= 0;
        end
        else begin
            // 计算亮度(Y)
            y_tmp1 <= 150 * g;
            // 计算蓝色色度(Cb)
            cb_tmp1 <= 85 * g;
            // 计算红色色度(Cr)
            cr_tmp1 <= 128 * r;
        end
    end
// 乘法3
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            y_tmp2 <= 0;
            cb_tmp2 <= 0;
            cr_tmp2 <= 0;
        end
        else begin
            // 计算亮度(Y)
            y_tmp2 <= (29 * b);
            // 计算蓝色色度(Cb)
            cb_tmp2 <= (128 * b);
            // 计算红色色度(Cr)
            cr_tmp2 <= (21 * b);
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            y_tmp <= 0;
            cb_tmp <= 0;
            cr_tmp <= 0;
        end
        else begin
            // 计算亮度(Y)
            y_tmp <= (77 * r + 150 * g + 29 * b);

            // 计算蓝色色度(Cb)
            cb_tmp <= ((-43 * r) + (-85 * g) + 128 * b + 32768);

            // 计算红色色度(Cr)
            cr_tmp <= ((128 * r) + (-107 * g) + (-21 * b) + 32768);

            // 计算亮度(Y)
            y_tmp <= y_tmp0 + y_tmp1 + y_tmp2;
            // 计算蓝色色度(Cb)
            cb_tmp <= 32768 - cb_tmp0 - cb_tmp1 + cb_tmp2;
//            // 计算红色色度(Cr)
            cr_tmp <= 32769 + cr_tmp0 - cr_tmp1 - cr_tmp2;
        end
    end
//    assign odata = {y_tmp[15:8],cb_tmp[15:8],cr_tmp[15:8]};
    assign odata = {y_tmp[15:8],y_tmp[15:8],y_tmp[15:8]};
endmodule