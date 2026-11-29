
# API Interaction Summary

## 1. What is a REST API?

A REST API allows different applications to communicate with each other over the internet using HTTP requests. It allows users to retrieve, send, update and delete data from a server.

## 2. HTTP Status Codes

- **200 OK:** The request was successful and the server returned the requested data.
- **404 Not Found:** The requested resource could not be found on the server.

## 3. jq Filter Used

Command:

`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

Explanation:

- `cat`: Reads the JSON file.
- `|`: Passes the output to the next command.
- `jq`: Processes and extracts JSON data.
- `name:.name`: Extracts the GitHub user's name.
- `repos:.public_repos`: Extracts the number of public repositories.
- `followers:.followers`: Extracts the follower count.
- `joined:.created_at`: Extracts the account creation date.
