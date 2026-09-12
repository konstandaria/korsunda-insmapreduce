#!/usr/bin/env python3

import sys
import random

ids = []

for line in sys.stdin:
    line = line.rstrip("\n")

    if not line:
        continue

    random_key, article_id = line.split("\t", 1)

    ids.append(article_id)

i = 0

while i < len(ids):
    group_size = random.randint(1, 5)

    group = ids[i:i + group_size]

    print(",".join(group))

    i += group_size