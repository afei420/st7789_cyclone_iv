`default_nettype none

module m_main(
    input  wire w_clk,
    output wire [3:0] w_led,
    output wire st7789_SDA,
    output wire st7789_SCL,
    output wire st7789_DC,
    output wire st7789_RES,
    output wire st7789_CS,
    output wire st7789_BL
);
    // 状态指示LED
    reg [31:0] r_cnt = 0;
    always @(posedge w_clk) r_cnt <= r_cnt + 1;
    assign w_led = r_cnt[26:23];
    
    // 显示控制器
    wire [15:0] w_raddr;
    wire [15:0] w_rdata;
    
    m_st7789_disp d1 (
        .w_clk(w_clk),
        .st7789_SDA(st7789_SDA),
        .st7789_SCL(st7789_SCL),
        .st7789_DC(st7789_DC),
        .st7789_RES(st7789_RES),
        .w_raddr(w_raddr),
        .w_rdata(w_rdata)
    );
    
    // 简单图形：对角线分割
    wire [7:0] x = w_raddr[7:0];
    wire [7:0] y = w_raddr[15:8];
    
    // 对角线：左上红色，右下蓝色
    assign w_rdata = (x < y) ? 16'hF800 : 16'h001F;
    assign st7789_BL = 1;
    assign st7789_CS = 0;
endmodule