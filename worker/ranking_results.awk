#!/usr/bin/gawk -f

BEGIN {
    # Optional: print header before processing
    printf "%-15s %5s\n", "Bot", "Wins"
    printf "%-15s %5s\n", "---", "----"
}

/^\t[A-Za-z0-9_]+\s+gagne\s+[0-9]+/ {
    bot = $1
    wins = $3
    total_wins[bot] += wins
}

END {
    # Sort by wins descending
    n = asorti(total_wins, sorted, "@val_num_desc")
    
    for (i = 1; i <= n; i++) {
        bot = sorted[i]
        printf "%-15s %5d\n", bot, total_wins[bot]
    }
}