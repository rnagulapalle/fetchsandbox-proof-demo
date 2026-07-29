#!/bin/sh
# Deliver the same webhook twice (at-least-once retry). Invariant: exactly 1 charge.
CHARGES=0; SEEN=""
. ./app.sh
handle evt_1
handle evt_1
echo "PROBE: charges=$CHARGES (expect 1)"
[ "$CHARGES" -eq 1 ]
