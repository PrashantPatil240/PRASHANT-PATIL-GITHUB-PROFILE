#!/usr/bin/env python3
"""Post-cutover validation: DNS resolution, TCP reachability and HTTP health.

Standard library only.

Usage:
    python scripts/validate_migration.py --config config.json

config.json:
{
  "checks": [
    {"name": "web dns",  "type": "dns",  "host": "app.example.com", "expect_ip": "10.0.0.4"},
    {"name": "db port",  "type": "tcp",  "host": "10.0.0.10", "port": 1433},
    {"name": "web health", "type": "http", "url": "https://app.example.com/health", "expect_status": 200}
  ]
}

Exit code is 0 when every check passes, 1 otherwise.
"""
import argparse
import json
import socket
import sys
import urllib.error
import urllib.request


def check_dns(c):
    ips = {i[4][0] for i in socket.getaddrinfo(c["host"], None)}
    expected = c.get("expect_ip")
    if expected and expected not in ips:
        return False, f"resolved {sorted(ips)}, expected {expected}"
    return True, f"resolved {sorted(ips)}"


def check_tcp(c):
    with socket.create_connection((c["host"], int(c["port"])), timeout=c.get("timeout", 5)):
        return True, "connected"


def check_http(c):
    expected = int(c.get("expect_status", 200))
    try:
        with urllib.request.urlopen(c["url"], timeout=c.get("timeout", 10)) as r:
            status = r.status
    except urllib.error.HTTPError as e:
        status = e.code
    return status == expected, f"status {status}, expected {expected}"


CHECKS = {"dns": check_dns, "tcp": check_tcp, "http": check_http}


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--config", required=True)
    args = parser.parse_args()

    with open(args.config, encoding="utf-8") as f:
        checks = json.load(f)["checks"]

    failed = 0
    for c in checks:
        try:
            ok, detail = CHECKS[c["type"]](c)
        except Exception as exc:  # network errors count as a failed check
            ok, detail = False, f"{type(exc).__name__}: {exc}"
        print(f"[{'PASS' if ok else 'FAIL'}] {c['name']}: {detail}")
        failed += 0 if ok else 1

    print(f"\n{len(checks) - failed}/{len(checks)} checks passed")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
