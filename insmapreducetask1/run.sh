#!/usr/bin/env python3

import sys
import random

ids = []

for line in sys.stdin:
    line = line.strip()

    if not line:
        continue

    _, identifier = line.split("\t", 1)

    ids.append(identifier)

i = 0

while i < len(ids):
    group_size = random.randint(1, 5)
    group = ids[i:i + group_size]

    print(",".join(group))

    i += group_size
