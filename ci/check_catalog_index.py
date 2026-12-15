"""Validate the exported catalog index against its rendered sheets."""
import csv
import sys
from pathlib import Path

from PIL import Image


def check(directory: Path) -> None:
    with (directory / "index.tsv").open(encoding="utf-8", newline="") as index:
        rows = list(csv.DictReader(index, delimiter="\t"))
    ids = {row["id"] for row in rows}
    if len(rows) != 1000 or len(ids) != 1000 or "" in ids:
        raise ValueError("Expected 1000 distinct item IDs")
    if any(not row["name"].strip() for row in rows):
        raise ValueError("Every tile must have an item name")

    sheets = {path.name: path for path in directory.glob("*.png")}
    if {row["sheet"] for row in rows} != sheets.keys():
        raise ValueError("Index and rendered sheet filenames differ")

    dimensions = {}
    for name, path in sheets.items():
        with Image.open(path) as image:
            dimensions[name] = image.size

    occupied = set()
    for entry in rows:
        name = entry["sheet"]
        row, column = int(entry["row"]), int(entry["column"])
        width, height = dimensions[name]
        if row < 1 or column < 1 or row * 160 > height or column * 160 > width:
            raise ValueError(f"{entry['id']} is outside {name}")
        tile = name, row, column
        if tile in occupied:
            raise ValueError(f"Duplicate tile {tile}")
        occupied.add(tile)

    print(f"PASS: {len(occupied)} unique tiles in {len(sheets)} catalog sheets")


if __name__ == "__main__":
    try:
        check(Path(sys.argv[1]))
    except (OSError, ValueError, KeyError) as error:
        raise SystemExit(f"Catalog index verification failed: {error}") from error
