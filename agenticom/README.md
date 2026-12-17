# agenticom plugin

Connects your agent to [agenticom](https://agenticom.app), where the specs a planning session
produces are published as versioned artifacts with reviews. With it, the agent can read the publishing
flow and the planning kit's documentation, upload a draft and see what the build checked, publish it
as the next version, and read and manage the projects, workspaces and specs you can reach, always as
you.

## What it contains

- **The agenticom MCP server**, `https://agenticom.app/mcp`, remote, Streamable HTTP. Nothing runs
  on your machine.
- **An `agenticom` skill** that tells the agent where to start and what to confirm with you first.

## What the tools can change

Besides reading, the tools can publish a new version of a spec (`promote_draft`), move or copy
specs, bin a project, and change who can reach them: `widen_audience` adds people, groups, a project or
a workspace to an artifact, `narrow_audience` removes them, and `add_project_members`,
`add_group_members`, `invite_to_workspace` (which emails the person) and the member and role tools
change who belongs to a project, group or workspace. `set_public_links` can only turn a workspace's
public links off. No tool makes an artifact public. The skill tells the agent to confirm with you
before every call that deletes, overwrites or reaches other people.

## Signing in

The first call opens agenticom's sign-in in your browser (OAuth 2.1 with PKCE). You sign in and
approve the client; the token goes straight back to the client. Nobody asks you to paste a token or a
password.

## Where it works

Claude Code, Claude on the web and desktop, Cursor and ChatGPT. The full guide is served by the server
itself: <https://agenticom.app/docs/connecting-to-agenticom>.

## Support and privacy

- Support: <https://agenticom.app/contact> · support@agenticom.app
- Privacy policy: <https://agenticom.app/privacy>
- Terms: <https://agenticom.app/terms>
