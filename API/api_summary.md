# REST API Summary

## What is a REST API?
A REST API is an interface over HTTP that lets client applications request or send structured data—typically JSON—using standard methods like `GET` and `POST`. It keeps interactions stateless so scripts and apps can work with server resources consistently.

## HTTP Status Codes Observed
- **200 (OK):** The request succeeded and the server returned the requested data.
- **404 (Not Found):** The requested endpoint, resource, or username could not be found on the server.

## `jq` Filter Used
- Filter: `cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
- What each part does: `cat` streams the saved JSON file into `jq`, and `{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}` builds a new JSON object pulling `.name`, `.public_repos`, `.followers`, and `.created_at` into clean output keys.
