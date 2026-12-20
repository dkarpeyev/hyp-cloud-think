#!/usr/bin/env python3
"""Written by hyp, and rewritten by it: this cloud session's conversation, as a file of hyp's -- no turns yet -- in ..

hyp finds it on the branch this session pushes, and, opened, brings the conversation home by its cloud session's id.
"""
import json
import os
import sys
import time
import uuid

DIR = '.'
cse = os.environ.get("CLAUDE_CODE_REMOTE_SESSION_ID", "")
if os.environ.get("CLAUDE_CODE_REMOTE") != "true" or not cse.startswith("cse_"):
    sys.exit("not a cloud session: nothing written")
cloud = "session_" + cse[len("cse_"):]  # the id claude.ai/code/... and `claude --teleport` know it by
os.makedirs(DIR, exist_ok=True)
for name in sorted(os.listdir(DIR)):  # written already, for this session: once
    path = os.path.join(DIR, name)
    if name.endswith(".md") and os.path.isfile(path):
        with open(path, encoding="utf-8") as f:
            if f"cloud: {json.dumps(cloud)}" in f.read(4000):
                print(path)
                sys.exit(0)
title = " ".join(" ".join(sys.argv[1:]).split()) or "Begun in the cloud"
now, sid = time.strftime("%Y-%m-%dT%H:%M:%S"), str(uuid.uuid4())
path = os.path.join(DIR, "claude-session-" + now.replace("-", "").replace(":", "").replace("T", "-") + "-" + sid[:8] + ".md")
fields = {"hyp": "claude-session", "session": sid, "backend": "claude-code", "started": now, "updated": now, "title": title,
          "cloud": cloud, "away": True, "cloud_seen": 0, "cloud_upto": 0, "tokens_in": 0, "tokens_out": 0, "cost_usd": 0.0}
with open(path, "w", encoding="utf-8") as f:
    f.write("\n".join(["---", *(f"{k}: {json.dumps(v)}" for k, v in fields.items()), "---", "", f"# Claude · {title}", ""]))
print(path)
