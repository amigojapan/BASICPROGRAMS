#include <stdio.h>
#include <stdlib.h>
#include <conio.h>

#define W 10
#define H 10
#define NUM_MINES 12

// CIA#1 Port A is mapped to Joystick Port 2 on the C64
#define CIA1_PRA *(volatile unsigned char*)0xDC00

#define JOY_UP    0x01
#define JOY_DOWN  0x02
#define JOY_LEFT  0x04
#define JOY_RIGHT 0x08
#define JOY_FIRE  0x10

// Bitfields to save memory space
typedef struct {
    unsigned char is_mine : 1;
    unsigned char is_revealed : 1;
    unsigned char is_flagged : 1;
    unsigned char adjacent_mines : 4;
} Cell;

Cell board[H][W];
int cursor_x = 0;
int cursor_y = 0;
int first_turn = 1;
int hit_mine = 0;

void init_board() {
    for (int y = 0; y < H; y++) {
        for (int x = 0; x < W; x++) {
            board[y][x].is_mine = 0;
            board[y][x].is_revealed = 0;
            board[y][x].is_flagged = 0;
            board[y][x].adjacent_mines = 0;
        }
    }
}

void generate_mines(int first_x, int first_y) {
    int mines_placed = 0;
    while(mines_placed < NUM_MINES) {
        int x = rand() % W;
        int y = rand() % H;
        
        // Ensure the first clicked tile and its immediate neighbors are safe
        int dx = abs(x - first_x);
        int dy = abs(y - first_y);
        if (dx <= 1 && dy <= 1) continue;
        
        if (!board[y][x].is_mine) {
            board[y][x].is_mine = 1;
            mines_placed++;
        }
    }
    
    // Calculate numbers for adjacent mines
    for (int y = 0; y < H; y++) {
        for (int x = 0; x < W; x++) {
            if (board[y][x].is_mine) continue;
            int count = 0;
            for (int dy = -1; dy <= 1; dy++) {
                for (int dx = -1; dx <= 1; dx++) {
                    if (dx == 0 && dy == 0) continue;
                    int nx = x + dx;
                    int ny = y + dy;
                    if (nx >= 0 && nx < W && ny >= 0 && ny < H) {
                        if (board[ny][nx].is_mine) count++;
                    }
                }
            }
            board[y][x].adjacent_mines = count;
        }
    }
}

void draw_board() {
    gotoxy(0, 5); // Offset down past the title text
    for (int y = 0; y < H; y++) {
        for (int x = 0; x < W; x++) {
            // Use reverse video for the cursor position
            if (x == cursor_x && y == cursor_y) revers(1);
            
            Cell c = board[y][x];
            if (c.is_flagged) putchar('F');
            else if (!c.is_revealed) putchar('#');
            else if (c.is_mine) putchar('*');
            else if (c.adjacent_mines > 0) putchar('0' + c.adjacent_mines);
            else putchar('.'); // Period for empty space
            
            if (x == cursor_x && y == cursor_y) revers(0);
        }
        putchar('\n'); // Fixed the double-spacing issue here
    }
}

// Iterative BFS flood-fill to prevent stack overflows on the 6502
int reveal_cell(int start_x, int start_y) {
    if (board[start_y][start_x].is_flagged || board[start_y][start_x].is_revealed) return 1;
    
    if (board[start_y][start_x].is_mine) {
        board[start_y][start_x].is_revealed = 1;
        return 0; // KABOOM
    }
    
    int queue_x[100];
    int queue_y[100];
    int head = 0, tail = 0;
    
    queue_x[tail] = start_x;
    queue_y[tail] = start_y;
    board[start_y][start_x].is_revealed = 1;
    tail++;
    
    while (head < tail) {
        int cx = queue_x[head];
        int cy = queue_y[head];
        head++;
        
        if (board[cy][cx].adjacent_mines == 0) {
            for (int dy = -1; dy <= 1; dy++) {
                for (int dx = -1; dx <= 1; dx++) {
                    if (dx == 0 && dy == 0) continue;
                    int nx = cx + dx;
                    int ny = cy + dy;
                    if (nx >= 0 && nx < W && ny >= 0 && ny < H) {
                        if (!board[ny][nx].is_revealed && !board[ny][nx].is_flagged) {
                            board[ny][nx].is_revealed = 1;
                            if (tail < 100) { // 100 max queue covers the entire 10x10 board safely
                                queue_x[tail] = nx;
                                queue_y[tail] = ny;
                                tail++;
                            }
                        }
                    }
                }
            }
        }
    }
    return 1; // Safe
}

int check_win() {
    for (int y = 0; y < H; y++) {
        for (int x = 0; x < W; x++) {
            if (!board[y][x].is_mine && !board[y][x].is_revealed) return 0;
        }
    }
    return 1;
}

int main() {
    clrscr();
    // Fixed title strings to just use \n
    printf("=== MINESWEEPER C64 ===\n");
    printf("JOYSTICK 2: MOVE / FIRE=REVEAL\n");
    printf("KEYBOARD: WASD=MOVE / SPACE=REVEAL\n");
    printf("          F=FLAG / Q=QUIT\n\n");
    
    init_board();
    
    // Track joystick state to enforce edge-triggering (you must let go of the stick)
    unsigned char last_joy = 0;
    
    while(1) {
        draw_board();
        
        if (hit_mine) {
            printf("\n*** KABOOM! GAME OVER ***\n");
            break;
        }
        if (check_win()) {
            printf("\n*** YOU WIN! ***\n");
            break;
        }
        
        char key = 0;
        unsigned char joy = 0;
        unsigned int input_delay_counter = 0;
        
        // Input Loop: Polls both Keyboard and Joystick Port 2
        while(1) {
            if (kbhit()) {
                key = getchar();
                joy = 0;
                break;
            }
            
            // Read hardware register. Invert bits so 1 = pressed
            unsigned char current_joy = (~CIA1_PRA) & 0x1F; 
            
            // Edge detection logic
            if (current_joy != 0 && current_joy != last_joy) {
                joy = current_joy;
                key = 0;
                last_joy = current_joy;
                break;
            } else if (current_joy == 0) {
                last_joy = 0;
            }
            
            input_delay_counter++;
        }
        
        // Use the delay from the player thinking as a true random seed
        if (first_turn && input_delay_counter > 0) {
            srand(input_delay_counter); 
        }
        
        int dx = 0, dy = 0;
        int do_reveal = 0, do_flag = 0;
        
        // Handle Keyboard mappings
        if (key == 'w' || key == 'W') dy = -1;
        if (key == 's' || key == 'S') dy = 1;
        if (key == 'a' || key == 'A') dx = -1;
        if (key == 'd' || key == 'D') dx = 1;
        if (key == 'f' || key == 'F') do_flag = 1;
        if (key == ' ' || key == 'r' || key == 'R') do_reveal = 1;
        
        if (key == 'q' || key == 'Q') {
            printf("\nQUIT.\n");
            break;
        }
        
        // Handle Joystick mappings
        if (joy & JOY_UP) dy = -1;
        if (joy & JOY_DOWN) dy = 1;
        if (joy & JOY_LEFT) dx = -1;
        if (joy & JOY_RIGHT) dx = 1;
        if (joy & JOY_FIRE) do_reveal = 1;
        
        // Update Cursor
        cursor_x += dx;
        cursor_y += dy;
        if (cursor_x < 0) cursor_x = 0;
        if (cursor_x >= W) cursor_x = W - 1;
        if (cursor_y < 0) cursor_y = 0;
        if (cursor_y >= H) cursor_y = H - 1;
        
        // Execute Actions
        if (do_reveal) {
            if (first_turn) {
                generate_mines(cursor_x, cursor_y);
                first_turn = 0;
            }
            if (!board[cursor_y][cursor_x].is_flagged) {
                if (!reveal_cell(cursor_x, cursor_y)) hit_mine = 1;
            }
        }
        
        if (do_flag) {
            if (!board[cursor_y][cursor_x].is_revealed) {
                board[cursor_y][cursor_x].is_flagged = !board[cursor_y][cursor_x].is_flagged;
            }
        }
    }
    
    return 0;
}