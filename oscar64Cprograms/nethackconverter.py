import urllib.request
import re
import html

def fetch_and_convert():
    url = "https://www.steelypips.org/nethack/soko-331.html"
    headers = {'User-Agent': 'Mozilla/5.0'}
    
    try:
        raw_data = urllib.request.urlopen(urllib.request.Request(url, headers=headers)).read().decode('utf-8')
        page_html = html.unescape(raw_data)
    except Exception as e:
        print(f"Error: {e}")
        return

    pre_blocks = re.findall(r'<pre>(.*?)</pre>', page_html, re.DOTALL)
    
    print("const MAX_LEVELS = 8;")
    print("const MAX_W = 40;")
    print("const MAX_H = 16;")
    print("const levels = [")
    
    level_count = 0
    for block in pre_blocks:
        lines = block.split('\n')
        # Filter for rows that actually look like map content
        grid = []
        for line in lines:
            # Skip lines that are likely part of a walkthrough text
            if re.search(r'[a-z]{4,}', line, re.IGNORECASE): continue
            clean = line.rstrip('\r\n').replace('-', '#').replace('|', '#').replace('+', ' ').replace('.', ' ')
            if '#' in clean and len(clean.strip()) > 5:
                grid.append(list(clean.ljust(40, ' ')))
        
        if len(grid) < 5: continue
        
        # Standardize: 1=Box, G=Goal, ^=Player, #=Wall, Space=Floor
        player_found = False
        for y in range(len(grid)):
            for x in range(len(grid[y])):
                char = grid[y][x]
                if char in ['0', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J']: # Treat letters/0 as boxes
                    grid[y][x] = '1'
                elif char == '^': 
                    grid[y][x] = 'G'
                elif char in ['<', '>']:
                    if not player_found:
                        grid[y][x] = '^'
                        player_found = True
                    else:
                        grid[y][x] = ' '
                elif char not in ['#', ' ']:
                    grid[y][x] = ' ' # Clear junk characters

        # Fix balance: Count 1s and Gs
        boxes = [(y,x) for y in range(len(grid)) for x in range(len(grid[y])) if grid[y][x] == '1']
        goals = [(y,x) for y in range(len(grid)) for x in range(len(grid[y])) if grid[y][x] == 'G']
        
        # Remove excess boxes or goals
        diff = len(boxes) - len(goals)
        if diff > 0: # More boxes than goals, turn excess boxes into floor
            for i in range(diff): grid[boxes[i][0]][boxes[i][1]] = ' '
        elif diff < 0: # More goals than boxes, turn excess goals into floor
            for i in range(abs(diff)): grid[goals[i][0]][goals[i][1]] = ' '

        # Print Output
        print(f"    // NETHACK SOKOBAN: LEVEL {level_count + 1}")
        print("    [")
        for row in grid[:16]:
            print(f'        "{"".join(row)}",')
        print("    ],")
        level_count += 1
        if level_count == 8: break
                
    print("];")

if __name__ == "__main__":
    fetch_and_convert()