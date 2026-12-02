import json

with open("API/posts.json") as f:
    posts = json.load(f)

with open("API/github_profile.json") as f:
    profile = json.load(f)

print("===== API ANALYSIS =====")
print("Total Posts:", len(posts))
print("Total Users:", len(set(p["userId"] for p in posts)))
print("First Post:", posts[0]["title"])
print("GitHub Username:", profile["login"])
print("Public Repositories:", profile["public_repos"])
print("Followers:", profile["followers"])
print("Following:", profile["following"])
