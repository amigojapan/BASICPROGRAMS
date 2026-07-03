#include <stdio.h>
#include <stdlib.h>
#include <conio.h>

// Screen dimensions
#define W 40
#define H 25

// Hardware Memory Pointers
static char * const Screen = (char *)0x0400;
static char * const Color = (char *)0xD800;

#define CIA1_PRA *(volatile unsigned char*)0xDC00
#define RAW_KEY  *(volatile unsigned char*)0x00C5

// Joystick Port 2 bits
#define JOY_UP    0x01
#define JOY_DOWN  0x02
#define JOY_LEFT  0x04
#define JOY_RIGHT 0x08
#define JOY_FIRE  0x10

// C64 Raw Keyboard Matrix Codes
#define KEY_W     9
#define KEY_A     10
#define KEY_S     13
#define KEY_D     18
#define KEY_SPACE 60
#define KEY_Q     62
#define KEY_NONE  64

// Arcade Physics
#define GRAVITY 8
#define FLAP_FORCE 180
#define MOVE_FORCE 40   
#define FRICTION 2      
#define MAX_VX 120
#define MAX_VY 250

// Player State
int px, py;
int vx, vy;
int player_alive;
int flap_cooldown;

// Enemy State
int ex, ey;
int evx, evy;
int enemy_alive;
int enemy_flap_cooldown;

// The collision map
char map[H][W];

void init_map() {
    int x, y;
    for(y = 0; y < H; y++) {
        for(x = 0; x < W; x++) {
            map[y][x] = 32; // Space
        }
    }
    
    // Platforms
    for(x = 0; x < W; x++) map[24][x] = 160;     // Bottom floor
    for(x = 10; x < 30; x++) map[16][x] = 160;   // Middle platform
    for(x = 0; x < 12; x++) map[8][x] = 160;     // Top Left platform
    for(x = 28; x < 40; x++) map[8][x] = 160;    // Top Right platform

    for(y = 0; y < H; y++) {
        for(x = 0; x < W; x++) {
            Screen[y * W + x] = map[y][x];
            Color[y * W + x] = 5; // Green platforms
        }
    }
}

// Sync to the C64's video refresh rate (50/60 Hz) for a specific number of frames
void wait_frames(int frames) {
    volatile unsigned char *raster = (volatile unsigned char *)0xD012;
    for(int i = 0; i < frames; i++) {
        while (*raster != 250);
        while (*raster == 250);
    }
}

// Safely get map data without risking memory crash
char get_map(int f_x, int f_y) {
    int grid_x = f_x >> 8;
    int grid_y = f_y >> 8;
    if (grid_x < 0) grid_x = 0;
    if (grid_x >= W) grid_x = W - 1;
    if (grid_y < 0) grid_y = 0;
    if (grid_y >= H) grid_y = H - 1;
    return map[grid_y][grid_x];
}

int main() {
    px = 10 << 8; py = 12 << 8;
    vx = 0; vy = 0;
    player_alive = 1; flap_cooldown = 0;

    ex = 30 << 8; ey = 6 << 8;
    evx = 0; evy = 0;
    enemy_alive = 1; enemy_flap_cooldown = 0;

    clrscr();
    init_map();
    
    Screen[(py >> 8) * W + (px >> 8)] = 81; 
    Color[(py >> 8) * W + (px >> 8)] = 7;
    Screen[(ey >> 8) * W + (ex >> 8)] = 87; 
    Color[(ey >> 8) * W + (ex >> 8)] = 2;

    // Start Screen Loop
    gotoxy(10, 12);
    printf(" PRESS SPACE TO JOUST ");
    while(1) {
        if (RAW_KEY == KEY_SPACE) break;
        if (((~CIA1_PRA) & 0x1F) & JOY_FIRE) break;
    }
    
    // Erase prompt
    gotoxy(10, 12);
    printf("                      ");

    while(1) {
        // --- 1. ERASE OLD POSITIONS ---
        if (player_alive) Screen[(py >> 8) * W + (px >> 8)] = 32;
        if (enemy_alive) Screen[(ey >> 8) * W + (ex >> 8)] = 32;

        // --- 2. INPUT HANDLING ---
        unsigned char key = RAW_KEY;
        unsigned char joy = (~CIA1_PRA) & 0x1F; 
        
        if (key == KEY_Q) break;
        
        if (flap_cooldown > 0) flap_cooldown--;
        if ((key == KEY_SPACE || (joy & JOY_FIRE) || (joy & JOY_UP)) && flap_cooldown == 0) {
            vy -= FLAP_FORCE;
            flap_cooldown = 20;
        }
        
        if (key == KEY_A || (joy & JOY_LEFT)) vx -= MOVE_FORCE;
        if (key == KEY_D || (joy & JOY_RIGHT)) vx += MOVE_FORCE;

        // --- 3. PHYSICS & COLLISIONS ---
        vy += GRAVITY;
        if (vx > 0) { vx -= FRICTION; if (vx < 0) vx = 0; } 
        else if (vx < 0) { vx += FRICTION; if (vx > 0) vx = 0; }
        
        if (vx > MAX_VX) vx = MAX_VX;
        if (vx < -MAX_VX) vx = -MAX_VX;
        if (vy > MAX_VY) vy = MAX_VY;
        if (vy < -MAX_VY) vy = -MAX_VY;

        // Player X
        px += vx;
        if (px < 0) px = (W - 1) << 8; 
        if (px >= W << 8) px = 0;      
        if (get_map(px, py) != 32) { px -= vx; vx = 0; }

        // Player Y
        py += vy;
        if (py < 0) { py = 0; vy = 0; } 
        if (get_map(px, py) != 32) { py -= vy; vy = 0; }

        // --- 4. ENEMY AI & PHYSICS ---
        if (enemy_alive) {
            evy += GRAVITY;
            
            if (enemy_flap_cooldown > 0) enemy_flap_cooldown--;
            if (ey > py && enemy_flap_cooldown == 0) {
                // Reduced flap probability so they are less aggressive vertically
                if (rand() % 100 < 15) { 
                    evy -= FLAP_FORCE;
                    enemy_flap_cooldown = 40; // Increased cooldown
                }
            }
            
            // Greatly reduced enemy acceleration (about 30% of original)
            if (ex < px) evx += (MOVE_FORCE / 3);
            if (ex > px) evx -= (MOVE_FORCE / 3);
            
            if (evx > 0) { evx -= FRICTION; if (evx < 0) evx = 0; }
            else if (evx < 0) { evx += FRICTION; if (evx > 0) evx = 0; }
            
            // Greatly reduced enemy top speed (about 30% of MAX_VX)
            if (evx > (MAX_VX / 3)) evx = (MAX_VX / 3);
            if (evx < -(MAX_VX / 3)) evx = -(MAX_VX / 3);

            // Enemy X
            ex += evx;
            if (ex < 0) ex = (W - 1) << 8;
            if (ex >= W << 8) ex = 0;
            if (get_map(ex, ey) != 32) { ex -= evx; evx = 0; }

            // Enemy Y
            ey += evy;
            if (ey < 0) { ey = 0; evy = 0; }
            if (get_map(ex, ey) != 32) { ey -= evy; evy = 0; }
        }

        // --- 5. COMBAT COLLISION ---
        if (player_alive && enemy_alive) {
            int pcx = px >> 8; int pcy = py >> 8;
            int ecx = ex >> 8; int ecy = ey >> 8;
            
            if (pcx == ecx && pcy == ecy) {
                int y_diff = py - ey;
                if (y_diff < 0) y_diff = -y_diff;
                
                if (y_diff < 128) {
                    vx = -vx; evx = -evx;
                    if (px < ex) { px -= 128; ex += 128; }
                    else { px += 128; ex -= 128; }
                } else if (py < ey) {
                    enemy_alive = 0; // Player is higher
                } else {
                    player_alive = 0; // Enemy is higher
                }
            }
        }

        // --- 6. DRAW NEW POSITIONS ---
        if (enemy_alive) {
            int idx = (ey >> 8) * W + (ex >> 8);
            Screen[idx] = 87; Color[idx] = 2; // Red
        }
        
        if (player_alive) {
            int idx = (py >> 8) * W + (px >> 8);
            Screen[idx] = 81; Color[idx] = 7; // Yellow
        } else {
            Screen[(py >> 8) * W + (px >> 8)] = 116; // Tombstone
        }
        
        wait_frames(2);
        
        if (!player_alive || !enemy_alive) {
            gotoxy(15, 12);
            if (!player_alive) printf(" GAME OVER ");
            else printf(" YOU WIN! ");
            
            wait_frames(90);
            break;
        }
    }
    
    return 0;
}