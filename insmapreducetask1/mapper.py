#!/usr/bin/env python3

import sys
import random

for line in sys.stdin:
    line = line.strip()

    if not line:
        continue

    random_key = random.random()

    print(f"{random_key}\t{line}")