#!/usr/bin/env python3

import sys
import random

for line in sys.stdin:
    line = line.rstrip("\n")

    if not line:
        continue

    article_id, text = line.split("\t", 1)

    random_key = random.random()

    print(f"{random_key}\t{article_id}")