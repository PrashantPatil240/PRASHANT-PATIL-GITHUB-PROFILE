#!/usr/bin/env python3
"""Compare cost per Resource Group from a CSV export against budgets and flag overruns.

Input CSV columns: resource_group,cost
Budgets JSON: {"rg-sales-dev": 50, "rg-ads-dev": 30}

Usage:
    python budget_check.py --costs costs.csv --budgets budgets.json [--warn-at 80]

Exit codes: 0 all fine, 1 warnings only, 2 at least one budget exceeded.
Standard library only.
"""
import argparse
import csv
import json
import sys
from collections import defaultdict


def load_costs(path):
    totals = defaultdict(float)
    with open(path, newline="", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            totals[row["resource_group"]] += float(row["cost"])
    return totals


def evaluate(totals, budgets, warn_at):
    results = []
    for rg, cost in sorted(totals.items(), key=lambda kv: -kv[1]):
        budget = budgets.get(rg)
        if budget is None:
            status, pct = "NO_BUDGET", None
        else:
            pct = 100.0 * cost / budget
            status = "OVER" if pct >= 100 else "WARN" if pct >= warn_at else "OK"
        results.append((rg, cost, budget, pct, status))
    return results


def main():
    p = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    p.add_argument("--costs", required=True)
    p.add_argument("--budgets", required=True)
    p.add_argument("--warn-at", type=float, default=80.0)
    a = p.parse_args()

    with open(a.budgets, encoding="utf-8") as f:
        budgets = json.load(f)

    results = evaluate(load_costs(a.costs), budgets, a.warn_at)
    print(f"{'Resource Group':<28}{'Cost':>10}{'Budget':>10}{'Used%':>8}  Status")
    for rg, cost, budget, pct, status in results:
        b = f"{budget:.2f}" if budget is not None else "-"
        pc = f"{pct:.1f}" if pct is not None else "-"
        print(f"{rg:<28}{cost:>10.2f}{b:>10}{pc:>8}  {status}")

    statuses = {r[4] for r in results}
    return 2 if "OVER" in statuses else 1 if "WARN" in statuses else 0


if __name__ == "__main__":
    sys.exit(main())
