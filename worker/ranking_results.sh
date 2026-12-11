#!/bin/bash
uploads="./uploads/uploads.txt"
results="./DISTRIBUTION/results.txt"
rankingresults="ranking_results.awk"
rankedResults="./rankedResults.txt"

    awk  -f "$rankingresults" "$results" > "$rankedResults"

