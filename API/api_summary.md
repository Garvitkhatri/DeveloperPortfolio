# API Summary

## What is a REST API?

A REST API lets one program ask another for data or actions over HTTP. Each resource has its own URL, and methods such as GET, POST, PUT and DELETE say what to do with it. The reply is usually JSON.

## HTTP Status Codes

- **200 OK:** the request worked and the server returned the data.
- **404 Not Found:** the server has nothing at the requested URL.

## jq Filter Used

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

| Part | What it does |
|------|--------------|
| `{ ... }` | Builds a new JSON object |
| `name:.name` | Copies the profile name |
| `repos:.public_repos` | Public repository count, renamed to `repos` |
| `followers:.followers` | Follower count |
| `joined:.created_at` | Account creation date, renamed to `joined` |

## Python Script

Run `python3 API/analyze.py` to print a summary of the two saved JSON files.
