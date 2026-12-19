"""Print the Apple teams Xcode is signed in to, one per line: ID|free or paid|name.

Reads the output of `defaults export com.apple.dt.Xcode -` on stdin.
"""
import plistlib
import sys

try:
    prefs = plistlib.loads(sys.stdin.buffer.read())
except Exception:
    prefs = {}

seen = {}
# The key has been renamed between Xcode versions, so accept both.
for key in ("IDEProvisioningTeamByIdentifier", "IDEProvisioningTeams"):
    for teams in (prefs.get(key) or {}).values():
        for team in teams:
            if team.get("teamID"):
                kind = "free" if team.get("isFreeProvisioningTeam") else "paid"
                seen[team["teamID"]] = f"{team['teamID']}|{kind}|{team.get('teamName', '')}"
print("\n".join(seen.values()))
