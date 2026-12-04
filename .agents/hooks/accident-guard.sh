#!/usr/bin/env python3
# Accident guardrail only — never a security boundary (real isolation is VM + sandbox + proxy + broker).
import json
import re
import sys

GIT_PUSH_RE = re.compile(
    r"\bgit\s+(?:(?:-C\s+\S+|--git-dir(?:=|\s+)\S+|--work-tree(?:=|\s+)\S+|-c\s+\S+)\s+)*push\b"
)
PROTECTED_PUSH_REPOS_RE = re.compile(
    r"(?:^|[/\s'\"=_-])(agent-configs|software-factory-blueprint|public-blueprint)\b"
)

DENY_PATTERNS = (
    (re.compile(r"(^|[;&|\s])rm\s+-[^\s]*r[^\s]*f[^\s]*\s+(/($|\s)|/\*|\~($|/|\s)|\$HOME($|/|\s))"), "Refusing catastrophic recursive delete targeting root or home directory."),
    (re.compile(r"(^|[;&|\s])rm\s+-[^\s]*f[^\s]*r[^\s]*\s+(/($|\s)|/\*|\~($|/|\s)|\$HOME($|/|\s))"), "Refusing catastrophic recursive delete targeting root or home directory."),
    (re.compile(r"(^|[;&|\s])mkfs(\.[a-z0-9]+)?\s+/dev/"), "Refusing direct filesystem format command on a block device."),
    (re.compile(r"(^|[;&|\s])dd\s+.*\bof=/dev/"), "Refusing raw dd write directly to /dev/ block device."),
)

ASK_PATTERNS = (
    (re.compile(r"\bgit\s+push\b[^\n]*(\s--force\b|\s-f\b|\s--force-with-lease\b)"), "Force-push can overwrite remote git history."),
    (re.compile(r"\bgit\s+reset\s+--hard\b"), "Hard reset discards uncommitted working tree changes."),
    (re.compile(r"(^|[;&|\s])sudo\s+"), "Privilege escalation via sudo requires explicit confirmation."),
)


def evaluate(command: str, cwd: str = "") -> dict:
    for pattern, reason in DENY_PATTERNS:
        if pattern.search(command):
            return {"decision": "deny", "reason": reason}
    if GIT_PUSH_RE.search(command):
        if PROTECTED_PUSH_REPOS_RE.search(command) or PROTECTED_PUSH_REPOS_RE.search(cwd):
            return {
                "decision": "deny",
                "reason": "Human-only git push: agents must never push public-origin repositories (agent-configs, software-factory-blueprint, public-blueprint).",
            }
        for pattern, reason in ASK_PATTERNS[:1]:
            if pattern.search(command):
                return {"decision": "ask", "reason": reason}
        return {"decision": "ask", "reason": "Pushing commits to a remote repository requires confirmation."}
    for pattern, reason in ASK_PATTERNS:
        if pattern.search(command):
            return {"decision": "ask", "reason": reason}
    return {"decision": "allow"}


def main() -> int:
    try:
        payload = json.load(sys.stdin)
    except Exception:
        print(json.dumps({"decision": "ask", "reason": "Unable to parse PreToolUse hook payload."}))
        return 0

    args = payload.get("toolCall", {}).get("args", {})
    command = args.get("CommandLine") or args.get("command") or ""
    cwd = payload.get("cwd") or ""
    print(json.dumps(evaluate(str(command), str(cwd))))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
