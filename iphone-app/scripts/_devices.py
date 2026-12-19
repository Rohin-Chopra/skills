"""Print real iPhones and iPads, one per line: UDID|name|paired|devmode|state.

Usage: _devices.py <file written by `xcrun devicectl list devices --json-output`>
paired and devmode are yes, no or unknown.
"""
import json
import sys


def dig(obj, *path):
    for key in path:
        obj = obj.get(key) if isinstance(obj, dict) else None
    return obj


with open(sys.argv[1]) as f:
    devices = (json.load(f).get("result") or {}).get("devices") or []

for d in devices:
    # Newer Xcodes use "properties"; older ones use the *Properties keys.
    hw = dig(d, "properties", "hardware") or d.get("hardwareProperties") or {}
    conn = dig(d, "properties", "connection") or d.get("connectionProperties") or {}
    if hw.get("platform") != "iOS" or hw.get("reality", "physical") != "physical":
        continue
    name = dig(d, "properties", "state", "name") or dig(d, "deviceProperties", "name") or "iPhone"
    pairing = conn.get("pairingState")
    paired = "unknown" if pairing is None else ("yes" if pairing == "paired" else "no")
    mode = dig(d, "properties", "state", "developerModeStatus") or dig(
        d, "deviceProperties", "developerModeStatus"
    )
    mode = next(iter(mode), None) if isinstance(mode, dict) else mode
    devmode = {"enabled": "yes", "disabled": "no"}.get(mode, "unknown")
    state = conn.get("state") or conn.get("tunnelState") or "unknown"
    print("|".join([hw.get("udid") or d.get("identifier", ""), name.replace("|", " "), paired, devmode, state]))
