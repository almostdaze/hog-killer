#!/bin/bash

THRESHOLD=80
LOG="logs/hog-killer.log"

mkdir -p logs

while true
do
    PID=$(pgrep -f cpu_hog.sh)

    if [ -n "$PID" ]; then
        CPU=$(ps -p "$PID" -o %cpu=)
        CPU=${CPU%.*}

        if [ "$CPU" -ge "$THRESHOLD" ]; then
            TIME=$(date '+%Y-%m-%d %H:%M:%S')

            echo "HOG FOUND: PID=$PID CPU=$CPU%"
            echo "$TIME HOG FOUND: PID=$PID CPU=$CPU%" >> "$LOG"

            kill -TERM "$PID"

            echo "KILLED PID=$PID"
            echo "$TIME KILLED PID=$PID" >> "$LOG"
        fi
    fi

    sleep 5
done
