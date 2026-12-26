"""Report network-layer byte deltas attributed to the demo app UID."""
import re
import sys
from pathlib import Path


MARKER = re.compile(
    r"^\S+\s+\S+\s+(\d+)\s+\d+\s+[IVDW]\s+CollectioneerDemoAds\s*:"
    r"\s+TRAFFIC (\w+) uid=(\d+) ms=(\d+) rx=(-?\d+) tx=(-?\d+)$",
    re.MULTILINE,
)


def summarize(path, expected):
    log = Path(path).read_text()
    samples = MARKER.findall(log)
    if [sample[1] for sample in samples] != expected:
        raise ValueError(f"{path}: missing or duplicate traffic checkpoints")
    identities = {(pid, uid) for pid, _, uid, _, _, _ in samples}
    if len(identities) != 1:
        raise ValueError(f"{path}: checkpoints span more than one process or UID")

    counters = [tuple(map(int, sample[3:])) for sample in samples]
    if any(value < 0 for sample in counters for value in sample):
        raise ValueError(f"{path}: device did not provide traffic counters")
    if any(any(a > b for a, b in zip(previous, current))
           for previous, current in zip(counters, counters[1:])):
        raise ValueError(f"{path}: traffic counters or elapsed time decreased")

    pid, uid = next(iter(identities))
    reporter = re.search(
        rf"^\S+\s+\S+\s+{pid}\s+\d+\s+[IVDW]\s+AppMetrica\s*:.*Activate reporter",
        log, re.MULTILINE,
    )
    print(f"{Path(path).stem}: pid={pid} uid={uid} reporter_activation={bool(reporter)}")
    print(f"  boot: rx={counters[0][1]} tx={counters[0][2]}")
    for before, after, phase in zip(counters, counters[1:], expected[1:]):
        ms, rx, tx = (right - left for left, right in zip(before, after))
        print(f"  until_{phase}: ms={ms} rx_delta={rx} tx_delta={tx}")


if __name__ == "__main__":
    try:
        shown, control, offline = sys.argv[1:]
        summarize(shown, ["boot", "before", "impression", "after"])
        summarize(control, ["boot", "before", "after"])
        summarize(offline, ["boot", "before", "after"])
    except (OSError, ValueError) as error:
        sys.exit(str(error))
