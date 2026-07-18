module pingpong_screen_move(
    input   logic clk,
    input   logic reset,
    input   logic videoOn,
    input   logic [10:0] pix_x, pix_y,
    output  logic [3:0] red,green,blue,
    output  logic [11:0] picData,
    output  logic [16:0] picAddr
    );
    logic [11:0] valid;
    localparam H_DISPLAY = 640;
    localparam H_SYNC    = 96;
    localparam H_BACK    = 48;
    localparam H_SYNC_START = H_SYNC + H_BACK;
    localparam V_DISPLAY = 480;
    localparam V_SYNC    = 2;
    localparam V_TOP     = 29;
    localparam V_SYNC_START = V_SYNC + V_TOP;
    localparam H_RIGHT_BORDER = H_SYNC_START+639;
    localparam BRICK1_X_L = H_SYNC_START + 20;
    localparam BRICK1_X_R = H_SYNC_START + 30;
    localparam BRICK2_X_L = H_SYNC_START + 20;
    localparam BRICK2_X_R = H_SYNC_START + 30;
    localparam BRICK3_X_L = H_SYNC_START + 20;
    localparam BRICK3_X_R = H_SYNC_START + 30;
    localparam BRICK4_X_L = H_SYNC_START + 20;
    localparam BRICK4_X_R = H_SYNC_START + 30;
    localparam BRICK5_X_L = H_SYNC_START + 35;
    localparam BRICK5_X_R = H_SYNC_START + 45;
    localparam BRICK6_X_L = H_SYNC_START + 35;
    localparam BRICK6_X_R = H_SYNC_START + 45;
    localparam BRICK7_X_L = H_SYNC_START + 35;
    localparam BRICK7_X_R = H_SYNC_START + 45;
    localparam BRICK8_X_L = H_SYNC_START + 35;
    localparam BRICK8_X_R = H_SYNC_START + 45;
    localparam BRICK9_X_L = H_SYNC_START + 50;
    localparam BRICK9_X_R = H_SYNC_START + 60;
    localparam BRICK10_X_L = H_SYNC_START + 50;
    localparam BRICK10_X_R = H_SYNC_START + 60;
    localparam BRICK11_X_L = H_SYNC_START + 50;
    localparam BRICK11_X_R = H_SYNC_START + 60;
    localparam BRICK12_X_L = H_SYNC_START + 50;
    localparam BRICK12_X_R = H_SYNC_START + 60;
    localparam BRICK1_Y_T = V_SYNC_START;
    localparam BRICK1_Y_B = V_SYNC_START + 110;
    localparam BRICK2_Y_T = V_SYNC_START + 120;
    localparam BRICK2_Y_B = V_SYNC_START + 230;
    localparam BRICK3_Y_T = V_SYNC_START + 240;
    localparam BRICK3_Y_B = V_SYNC_START + 350;
    localparam BRICK4_Y_T = V_SYNC_START + 360;
    localparam BRICK4_Y_B = V_SYNC_START + 480;
    localparam BRICK5_Y_T = V_SYNC_START;
    localparam BRICK5_Y_B = V_SYNC_START + 110;
    localparam BRICK6_Y_T = V_SYNC_START + 120;
    localparam BRICK6_Y_B = V_SYNC_START + 230;
    localparam BRICK7_Y_T = V_SYNC_START + 240;
    localparam BRICK7_Y_B = V_SYNC_START + 350;
    localparam BRICK8_Y_T = V_SYNC_START + 360;
    localparam BRICK8_Y_B = V_SYNC_START + 480;
    localparam BRICK9_Y_T = V_SYNC_START;
    localparam BRICK9_Y_B = V_SYNC_START + 110;
    localparam BRICK10_Y_T = V_SYNC_START + 120;
    localparam BRICK10_Y_B = V_SYNC_START + 230;
    localparam BRICK11_Y_T = V_SYNC_START + 240;
    localparam BRICK11_Y_B = V_SYNC_START + 350;
    localparam BRICK12_Y_T = V_SYNC_START + 360;
    localparam BRICK12_Y_B = V_SYNC_START + 480;
    localparam BAR_X_L = H_SYNC_START + 600;
    localparam BAR_X_R = H_SYNC_START + 605;
    localparam BAR_Y_SIZE = 70;
    localparam BAR_Y_T = V_SYNC_START + V_DISPLAY/2 - BAR_Y_SIZE /2;
    localparam BAR_Y_B = BAR_Y_T + BAR_Y_SIZE - 1;
    localparam BAR_V = 4;
    localparam BALL_SIZE = 8;
    localparam BALL_X_L = H_SYNC_START + 580;
    localparam BALL_X_R = BALL_X_L + BALL_SIZE - 1;
    localparam BALL_Y_T = V_SYNC_START + V_DISPLAY/2 - BALL_SIZE /2;
    localparam BALL_Y_B = BALL_Y_T + BALL_SIZE - 1;
    localparam BALL_V = 2;
    logic wall1,wall2,wall3,wall4,wall5,wall6,wall7,wall8,wall9,wall10,wall11,wall12;
    logic bar,ball,pic;
    logic [3:0] wall_r, wall_g, wall_b;
    logic [3:0] bar_r, bar_g, bar_b;
    logic [3:0] ball_r, ball_g, ball_b;
    logic [3:0] pic_r, pic_g, pic_b;
    assign wall1 = (BRICK1_X_L <= pix_x) && (pix_x <= BRICK1_X_R) && (BRICK1_Y_T <= pix_y)&&(pix_y <= BRICK1_Y_B) && !valid[0];
    assign wall2 = (BRICK2_X_L <= pix_x) && (pix_x <= BRICK2_X_R) && (BRICK2_Y_T <= pix_y)&&(pix_y <= BRICK2_Y_B) && !valid[1];
    assign wall3 = (BRICK3_X_L <= pix_x) && (pix_x <= BRICK3_X_R) && (BRICK3_Y_T <= pix_y)&&(pix_y <= BRICK3_Y_B) && !valid[2];
    assign wall4 = (BRICK4_X_L <= pix_x) && (pix_x <= BRICK4_X_R) && (BRICK4_Y_T <= pix_y)&&(pix_y <= BRICK4_Y_B) && !valid[3];
    assign wall5 = (BRICK5_X_L <= pix_x) && (pix_x <= BRICK5_X_R) && (BRICK5_Y_T <= pix_y)&&(pix_y <= BRICK5_Y_B) && !valid[4];
    assign wall6 = (BRICK6_X_L <= pix_x) && (pix_x <= BRICK6_X_R) && (BRICK6_Y_T <= pix_y)&&(pix_y <= BRICK6_Y_B) && !valid[5];
    assign wall7 = (BRICK7_X_L <= pix_x) && (pix_x <= BRICK7_X_R) && (BRICK7_Y_T <= pix_y)&&(pix_y <= BRICK7_Y_B) && !valid[6];
    assign wall8 = (BRICK8_X_L <= pix_x) && (pix_x <= BRICK8_X_R) && (BRICK8_Y_T <= pix_y)&&(pix_y <= BRICK8_Y_B) && !valid[7];
    assign wall9 = (BRICK9_X_L <= pix_x) && (pix_x <= BRICK9_X_R) && (BRICK9_Y_T <= pix_y)&&(pix_y <= BRICK9_Y_B) && !valid[8];
    assign wall10 = (BRICK10_X_L <= pix_x) && (pix_x <= BRICK10_X_R) && (BRICK10_Y_T <= pix_y)&&(pix_y <= BRICK10_Y_B) && !valid[9];
    assign wall11 = (BRICK11_X_L <= pix_x) && (pix_x <= BRICK11_X_R) && (BRICK11_Y_T <= pix_y)&&(pix_y <= BRICK11_Y_B) && !valid[10];
    assign wall12 = (BRICK11_X_L <= pix_x) && (pix_x <= BRICK11_X_R) && (BRICK12_Y_T <= pix_y)&&(pix_y <= BRICK12_Y_B) && !valid[11];
    assign wall_r = 4'b0000;
    assign wall_g = 4'b0000;
    assign wall_b = 4'b1111;
    logic [10:0] bar_y_t, bar_y_b;
    assign bar_y_t = V_SYNC_START + V_DISPLAY/2 - BAR_Y_SIZE /2;
    assign bar_y_b = bar_y_t + BAR_Y_SIZE - 1;
    assign bar = ((BAR_X_L <= pix_x) && (pix_x<= BAR_X_R) && (bar_y_t <= pix_y) && (pix_y<=bar_y_b));
    assign bar_r = 4'b0000;
    assign bar_g = 4'b1111;
    assign bar_b = 4'b0000;
    logic [10:0] ball_x_l, ball_x_r;
    logic [10:0] ball_y_t, ball_y_b;
    logic [10:0] ball_dx, ball_dy;
    logic [11:0] bump;
    assign bump[0] = (ball_x_l <= BRICK1_X_R) && (ball_y_t >= BRICK1_Y_T) && (BRICK1_Y_B>=ball_y_t) && !valid[0];
    assign bump[1] = (ball_x_l <= BRICK2_X_R) && (ball_y_t >= BRICK2_Y_T) && (BRICK2_Y_B>=ball_y_t) && !valid[1];
    assign bump[2] = (ball_x_l <= BRICK3_X_R) && (ball_y_t >= BRICK3_Y_T) && (BRICK3_Y_B>=ball_y_t) && !valid[2];
    assign bump[3] = (ball_x_l <= BRICK4_X_R) && (ball_y_t >= BRICK4_Y_T) && (BRICK4_Y_B>=ball_y_t) && !valid[3];
    assign bump[4] = (ball_x_l <= BRICK5_X_R) && (ball_y_t >= BRICK5_Y_T) && (BRICK5_Y_B>=ball_y_t) && !valid[4];
    assign bump[5] = (ball_x_l <= BRICK6_X_R) && (ball_y_t >= BRICK6_Y_T) && (BRICK6_Y_B>=ball_y_t) && !valid[5];
    assign bump[6] = (ball_x_l <= BRICK7_X_R) && (ball_y_t >= BRICK7_Y_T) && (BRICK7_Y_B>=ball_y_t) && !valid[6];
    assign bump[7] = (ball_x_l <= BRICK8_X_R) && (ball_y_t >= BRICK8_Y_T) && (BRICK8_Y_B>=ball_y_t) && !valid[7];
    assign bump[8] = (ball_x_l <= BRICK9_X_R) && (ball_y_t >= BRICK9_Y_T) && (BRICK9_Y_B>=ball_y_t) && !valid[8];
    assign bump[9] = (ball_x_l <= BRICK10_X_R) && (ball_y_t >= BRICK10_Y_T) && (BRICK10_Y_B>=ball_y_t) && !valid[9];
    assign bump[10] = (ball_x_l <= BRICK11_X_R) && (ball_y_t >= BRICK11_Y_T) && (BRICK11_Y_B>=ball_y_t) && !valid[10];
    assign bump[11] = (ball_x_l <= BRICK12_X_R) && (ball_y_t >= BRICK12_Y_T) && (BRICK12_Y_B>=ball_y_t) && !valid[11];
    always @(posedge clk, posedge reset) 
    begin
        if(reset)
        begin
            ball_x_l <= BALL_X_L;
            ball_y_t <= BALL_Y_T;
            ball_dx <= -1 * BALL_V;
            ball_dy <= -1 * BALL_V;
        end
        else
        begin
            ball_x_l <= ball_x_l + ball_dx;
            ball_y_t <= ball_y_t + ball_dy;
            if(ball_y_t <= V_SYNC_START)
                ball_dy <= BALL_V;
            else if(ball_y_b >= V_SYNC_START + V_DISPLAY)
                ball_dy <= -1 * BALL_V;
            else if(bump[0])
                begin
                ball_dx <= BALL_V;
                valid[0] = 1;
                end
            else if(bump[1])
                begin
                ball_dx <= BALL_V;
                valid[1] = 1;
                end
            else if(bump[2])
                begin
                ball_dx <= BALL_V;
                valid[2] = 1;
                end
             else if(bump[3])
                begin
                ball_dx <= BALL_V;
                valid[3] = 1;
                end
             else if(bump[4])
                begin
                ball_dx <= BALL_V;
                valid[4] = 1;
                end
             else if(bump[5])
                begin
                ball_dx <= BALL_V;
                valid[5] = 1;
                end
             else if(bump[6])
                begin
                ball_dx <= BALL_V;
                valid[6] = 1;
                end
             else if(bump[7])
                begin
                ball_dx <= BALL_V;
                valid[7] = 1;
                end
             else if(bump[8])
                begin
                ball_dx <= BALL_V;
                valid[8] = 1;
                end
             else if(bump[9])
                begin
                ball_dx <= BALL_V;
                valid[9] = 1;
                end
             else if(bump[10])
                begin
                ball_dx <= BALL_V;
                valid[10] = 1;
                end
             else if(bump[11])
                begin
                ball_dx <= BALL_V;
                valid[11] = 1;
                end
             else if((ball_x_r >= BAR_X_L) && (ball_y_t >= bar_y_t) && (ball_y_t <= bar_y_b))
                ball_dx <= -1* BALL_V;
             else if(ball_x_r >= H_SYNC_START + H_DISPLAY)
                ball_dx <= -1* BALL_V;
            end
       end
       assign ball_x_r = ball_x_l + BALL_SIZE -1;
       assign ball_y_b = ball_y_t + BALL_SIZE -1;
       logic [2:0] rom_addr ,rom_col;
       logic rom_bit;
       logic [7:0] rom_data;
       always_comb
            case(rom_addr)
                3'h0: rom_data = 8'b0011_1100;
                3'h1: rom_data = 8'b0111_1110;
                3'h2: rom_data = 8'b1111_1111;
                3'h3: rom_data = 8'b1111_1111;
                3'h4: rom_data = 8'b1111_1111;
                3'h5: rom_data = 8'b1111_1111;
                3'h6: rom_data = 8'b0111_1110;
                3'h7: rom_data = 8'b0011_1100;
            endcase
      assign rom_col = pix_x[2:0] - ball_x_l[2:0];
      assign rom_addr = pix_y[2:0] - ball_y_t[2:0];
      assign rom_bit = rom_data[rom_col];
      assign ball = ((ball_x_l<=pix_x)&&(pix_x<=ball_x_r)&&(ball_y_t <=pix_y)&&(pix_y<=ball_y_b))& rom_bit;
      assign ball_r = 4'b1111;
      assign ball_g = 4'b0000;
      assign ball_b = 4'b0000;
      logic [10:0] C, R;
      assign C = (H_DISPLAY -320) / 2;
      assign R = (V_DISPLAY -320) / 2;
      logic [10:0] xPic, yPic;
      assign xPic = pix_x - H_SYNC_START - C;
      assign yPic = pix_y - V_SYNC_START - R;
      assign picADDr = 320 * yPic + xPic;
      assign pic = ((pix_x > H_SYNC_START + C) && (pix_x < H_SYNC_START+C+320) && (pix_y > V_SYNC_START + R) &&(pix_y < V_SYNC_START+R+320));
      assign pic_r = 4'b1110;
      assign pic_g = 4'b1110;
      assign pic_b = 4'b1110;
      always_comb
        if(~videoOn)
        begin
            red = 4'b0000;
            green = 4'b0000;
            blue = 4'b0000;
        end
        else if(wall1)
        begin
            red = wall_r;
            green = wall_g;
            blue = wall_b;
        end
        else if(wall2)
        begin
            red = wall_r;
            green = wall_g;
            blue = wall_b;
        end
        else if(wall3)
        begin
            red = wall_r;
            green = wall_g;
            blue = wall_b;
        end
        else if(wall4)
        begin
            red = wall_r;
            green = wall_g;
            blue = wall_b;
        end
        else if(wall5)
        begin
            red = wall_r;
            green = wall_g;
            blue = wall_b;
        end
        else if(wall6)
        begin
            red = wall_r;
            green = wall_g;
            blue = wall_b;
        end
        else if(wall7)
        begin
            red = wall_r;
            green = wall_g;
            blue = wall_b;
        end
        else if(wall8)
        begin
            red = wall_r;
            green = wall_g;
            blue = wall_b;
        end
        else if(wall9)
        begin
            red = wall_r;
            green = wall_g;
            blue = wall_b;
        end
        else if(wall10)
        begin
            red = wall_r;
            green = wall_g;
            blue = wall_b;
        end
        else if(wall11)
        begin
            red = wall_r;
            green = wall_g;
            blue = wall_b;
        end
        else if(wall12)
        begin
            red = wall_r;
            green = wall_g;
            blue = wall_b;
        end
        else if(ball)
        begin
            red = ball_r;
            green = ball_g;
            blue = ball_b;
        end
        else if(bar)
        begin
            red = bar_r;
            green = bar_g;
            blue = bar_b;
        end
        else if(pic)
        begin
            red = pic_r;
            green = pic_g;
            blue = pic_b;
        end
        else
        begin
            red = 4'b1110;
            green = 4'b1110;
            blue = 4'b1110;
       end
endmodule
