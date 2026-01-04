#!/usr/bin/env python3
import sys

current_feat = None
count_0 = 0
count_1 = 0

def emit_result(feat, c0, c1):
    total = c0 + c1
    if total == 0:
        rate = 0.0
    else:
        rate = c1 / total
    # feature \t count_0 \t count_1 \t readmission_rate
    print(f"{feat}\t{c0}\t{c1}\t{rate:.6f}")

for line in sys.stdin:
    line = line.strip()
    if not line:
        continue

    try:
        feat, label = line.split("\t")
    except ValueError:
        # malformed line, skip
        continue

    if current_feat is None:
        current_feat = feat

    if feat != current_feat:
        # finish previous feature
        emit_result(current_feat, count_0, count_1)
        current_feat = feat
        count_0 = 0
        count_1 = 0

    if label == "1":
        count_1 += 1
    else:
        # treat anything not "1" as class 0
        count_0 += 1

# emit last feature
if current_feat is not None:
    emit_result(current_feat, count_0, count_1)
