#!/usr/bin/env python3
# Author: Garvit Khatri (Roll No. 2601660023)
# Purpose: Read the saved API responses and print a short summary.

import json
from pathlib import Path

# Folder that contains this script, so it works from any directory
folder = Path(__file__).parent

profile = json.loads((folder / "github_profile.json").read_text(encoding="utf-8"))
posts = json.loads((folder / "sample_posts.json").read_text(encoding="utf-8"))

print("GitHub profile")
print("  Name        :", profile["name"].strip())
print("  Public repos:", profile["public_repos"])
print("  Followers   :", profile["followers"])
print("  Joined      :", profile["created_at"][:10])

print("JSONPlaceholder")
print("  Total posts :", len(posts))
print("  First title :", posts[0]["title"])
