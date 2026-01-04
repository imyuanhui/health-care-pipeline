#!/usr/bin/env python3
import sys

# Only analyse these feature families.
# Adjust these prefixes to match how you encoded features.
TARGET_PREFIXES = ("age=", "gender=", "adm=", "labs=", "meds=")

def keep_feature(feat: str) -> bool:
    return feat.startswith(TARGET_PREFIXES)

for line in sys.stdin:
    line = line.strip()
    if not line:
        continue

    parts = line.split()
    label = parts[0]         # "0" or "1"
    feats = parts[1:]

    for feat in feats:
        if keep_feature(feat):
            # key = feature value, value = label
            # Reducer will aggregate how many 0s and 1s per feature
            print(f"{feat}\t{label}")
