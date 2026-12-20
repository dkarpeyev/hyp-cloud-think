#!/usr/bin/env python3
"""Written by hyp, and rewritten by it: this cloud session's conversation, as a file of hyp's, in ..

    cloud-conversation.py "<title>"                        its file written -- no turns yet -- once
    cloud-conversation.py [--file <path>] --rename "<title>"  its file retitled

hyp finds the file on the branch this session pushes, and, opened, brings the conversation home by its cloud
session's id -- its title as the file has it.
"""
import json
import os
import sys
import time
import uuid

DIR = '.'
HEADING = "# Claude · "


def cloud_id():
    """This cloud session's id, as claude.ai/code/... and `claude --teleport` know it: session_..."""
    cse = os.environ.get("CLAUDE_CODE_REMOTE_SESSION_ID", "")
    if os.environ.get("CLAUDE_CODE_REMOTE") != "true" or not cse.startswith("cse_"):
        sys.exit("not a cloud session: nothing written")
    return "session_" + cse[len("cse_"):]


def found(cloud):
    """The file of the conversation whose cloud session is *cloud*, in DIR; None for none."""
    for name in sorted(os.listdir(DIR)) if os.path.isdir(DIR) else ():
        path = os.path.join(DIR, name)
        if name.endswith(".md") and os.path.isfile(path):
            with open(path, encoding="utf-8") as f:
                if f"cloud: {json.dumps(cloud)}" in f.read(4000):
                    return path
    return None


def title_of(words):
    return " ".join(" ".join(words).split())


def rename(path, title):
    """The file at *path* retitled *title*: its front matter's title, and its heading."""
    with open(path, encoding="utf-8") as f:
        text = f.read()
    if not text.startswith("---\n") or "\n---\n" not in text[4:]:
        sys.exit(f"{path} is no conversation of hyp's: nothing renamed")
    head, body = text[4:].split("\n---\n", 1)
    lines = [f"title: {json.dumps(title)}" if line.startswith("title: ") else line for line in head.split("\n")]
    if not any(line.startswith("title: ") for line in lines):
        lines.append(f"title: {json.dumps(title)}")
    rows = body.split("\n")
    for k, row in enumerate(rows):
        if row.startswith(HEADING):
            rows[k] = HEADING + title
            break
    with open(path, "w", encoding="utf-8") as f:
        f.write("---\n" + "\n".join(lines) + "\n---\n" + "\n".join(rows))


args = sys.argv[1:]
given = None
if args[:1] == ["--file"]:
    if len(args) < 2:
        sys.exit("--file: which file?")
    given, args = args[1], args[2:]
cloud = cloud_id()
if args[:1] == ["--rename"]:
    title = title_of(args[1:])
    if not title:
        sys.exit("--rename: to what?")
    path = given or found(cloud)
    if path is None or not os.path.isfile(path):
        sys.exit("found no file of this conversation: give it with --file <path>")
    rename(path, title)
    print(path)
    sys.exit(0)
os.makedirs(DIR, exist_ok=True)
path = found(cloud)
if path is not None:  # written already, for this session: once
    print(path)
    sys.exit(0)
title = title_of(args) or "Begun in the cloud"
now, sid = time.strftime("%Y-%m-%dT%H:%M:%S"), str(uuid.uuid4())
path = os.path.join(DIR, "claude-session-" + now.replace("-", "").replace(":", "").replace("T", "-") + "-" + sid[:8] + ".md")
fields = {"hyp": "claude-session", "session": sid, "backend": "claude-code", "started": now, "updated": now, "title": title,
          "cloud": cloud, "away": True, "cloud_seen": 0, "cloud_upto": 0, "tokens_in": 0, "tokens_out": 0, "cost_usd": 0.0}
with open(path, "w", encoding="utf-8") as f:
    f.write("\n".join(["---", *(f"{k}: {json.dumps(v)}" for k, v in fields.items()), "---", "", HEADING + title, ""]))
print(path)
