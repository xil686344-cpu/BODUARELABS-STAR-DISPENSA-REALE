"""Suggest recipes from the real pantry. Offline CLI."""
import argparse
import json
import os
import sys
sys.path.insert(0, os.path.dirname(__file__))
from store import Store

DB = os.path.join(os.path.dirname(__file__), "..", "dispensa.json")
SEED = os.path.join(os.path.dirname(__file__), "..", "app", "data.json")


def load_data():
    store = Store(DB)
    raw = store.load(None)
    if raw:
        return raw, store
    with open(SEED, encoding="utf-8") as f:
        seed = json.load(f)
    data = {"pantry": list(seed["pantry"]), "recipes": list(seed["recipes"])}
    return data, store


def save_data(data, store):
    store.data = data
    store.save()


def suggest(data):
    have = {p.lower() for p in data["pantry"]}
    ranked = []
    for r in data["recipes"]:
        needs = r["needs"]
        missing = [n for n in needs if n.lower() not in have]
        coverage = (len(needs) - len(missing)) / len(needs) if needs else 1.0
        ranked.append((coverage, len(missing), r, missing))
    ranked.sort(key=lambda t: (-t[0], t[1], t[2]["title"]))
    return ranked


def main(argv=None):
    ap = argparse.ArgumentParser(prog="dispensa")
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("suggest")
    p_add = sub.add_parser("add")
    p_add.add_argument("item")
    p_rm = sub.add_parser("remove")
    p_rm.add_argument("item")
    sub.add_parser("pantry")
    args = ap.parse_args(argv)
    data, store = load_data()
    if args.cmd == "suggest":
        for cov, _, r, missing in suggest(data):
            flag = "PRONTA" if not missing else "manca: " + ", ".join(missing)
            print(f"{int(cov*100)}% {r['title']} — {flag}")
    elif args.cmd == "add":
        if args.item not in data["pantry"]:
            data["pantry"].append(args.item)
            save_data(data, store)
        print("ok")
    elif args.cmd == "remove":
        data["pantry"] = [p for p in data["pantry"] if p != args.item]
        save_data(data, store)
        print("ok")
    elif args.cmd == "pantry":
        for p in sorted(data["pantry"]):
            print(p)


if __name__ == "__main__":
    main()
