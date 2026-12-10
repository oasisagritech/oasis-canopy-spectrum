"""Calculate per-record measurements from a UTF-8 CSV, writing results to stdout."""
import argparse
import csv
import io
import math
from pathlib import Path
import sys

FIELDS = ['red_photon_signal', 'far_red_photon_signal', 'internode_start_mm', 'internode_end_mm']
METRICS = ['red_far_red_ratio', 'internode_gain_mm']


def calculate(values):
    red, far_red, start, end = values
    if min(red, start, end) < 0 or far_red <= 0:
        raise ValueError("Light and lengths must be non-negative, with positive far-red")
    return red / far_red, end - start


def analyze(source):
    reader = csv.DictReader(source)
    required = ["record_id", *FIELDS]
    if reader.fieldnames != required:
        raise ValueError(f"Expected header: {','.join(required)}")
    output = io.StringIO(newline="")
    writer = csv.writer(output)
    writer.writerow(["record_id", *METRICS])
    seen = set()
    for row in reader:
        try:
            record = row["record_id"].strip()
            if None in row or not record or record in seen:
                raise ValueError("Extra column, empty ID or duplicate ID")
            values = [float(row[key]) for key in FIELDS]
            if not all(math.isfinite(value) for value in values):
                raise ValueError("All measurements must be finite")
            results = calculate(values)
            if not all(math.isfinite(value) for value in results):
                raise ValueError("Calculated value is out of range")
        except (TypeError, ValueError, OverflowError) as exc:
            raise ValueError(f"Line {reader.line_num}: {exc}") from exc
        writer.writerow([record, *(format(value, ".10g") for value in results)])
        seen.add(record)
    if not seen:
        raise ValueError("Expected at least one measurement")
    return output.getvalue()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("csv_path", type=Path)
    args = parser.parse_args()
    try:
        with args.csv_path.open(encoding="utf-8-sig", newline="") as source:
            sys.stdout.write(analyze(source))
    except (OSError, ValueError, csv.Error) as exc:
        parser.exit(2, f"{exc}\n")
