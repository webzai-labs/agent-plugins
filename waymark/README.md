# Waymark plugin

Connects your agent to [Waymark](https://waymarkroutes.com/), a site of published long-distance walking routes. With it, the agent can search the routes and days on the site, read one in full, read a route day by day with only the stages, distances and stops its page states, and, after you sign in, save the plan as a shared trip and edit it.

## What it contains

- **The Waymark MCP server**, `https://waymarkroutes.com/chatgpt/mcp`: remote, Streamable HTTP. Nothing runs on your machine.
- **A `waymark` skill** that tells the agent where to start and what to confirm with you first.

## Signing in

`search`, `fetch` and `read_published_route` need no account. `list_trips`, `get_trip`, `create_trip`, `update_trip`, `set_route` and `delete_trip` act on your Waymark account, so the first one opens Waymark's sign-in in your browser (OAuth 2.1 with PKCE). You sign in on the site and approve the client; the token goes straight back to the client. Nobody asks you to paste a token or a password.

## What the tools can change

The tools that write act as your signed-in Waymark account, and the group sees your username on them.

- `create_trip` publishes a new shared trip as a public page on Waymark. `update_trip` edits it, and `set_route` replaces its day-by-day plan.
- `delete_trip` deletes a trip you created, for everyone who has its link.
- `ask_group`, `add_option`, `update_option`, `update_decision`, `answer_question`, `propose_route` and `add_feedback` post questions, options, answers, alternative routes and comments on a shared trip page that the group can see.
- `report_gap` sends Waymark a note of a place or topic it does not cover yet, with the public links used. It holds no names or contact details.

`set_route` and `delete_trip` ask you for a clear yes first. None of these tools sends email, pays or books.

## Installing

| Client | How |
|---|---|
| Claude Code | `/plugin marketplace add webzai-labs/agent-plugins` then `/plugin install waymark@webzai-labs` |
| Claude (web, desktop) | Settings, Connectors, Add custom connector, `https://waymarkroutes.com/chatgpt/mcp` |
| Cursor | Install from the Cursor marketplace, or add `{"mcpServers": {"waymark": {"url": "https://waymarkroutes.com/chatgpt/mcp"}}}` to `mcp.json` |
| ChatGPT | Search for Waymark in ChatGPT's Apps |

## Support and privacy

- Website: <https://waymarkroutes.com/>
- Support: <https://waymarkroutes.com/support>, hello@waymarkroutes.com
- Privacy policy: <https://waymarkroutes.com/privacy>
- Terms: <https://waymarkroutes.com/terms>
