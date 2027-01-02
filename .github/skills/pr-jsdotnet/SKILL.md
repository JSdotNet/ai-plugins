---
name: pr-jsdotnet
description: 'Create a GitHub Pull Request in any JSdotNet repository through the `gh` CLI using JSdotNet account credentials for that command only. Use this skill when Copilot runs on a different account but the PR must be created as JSdotNet with a stable, repeatable workflow.'
---

# Create PR in JSdotNet Repositories

Create the pull request with `gh pr create` under the JSdotNet account, never with the host's
built-in pull request tool.

Run this from an agent with shell access. A specialist agent such as `architecture:architect`
may have none: return to the default agent first, or stop and ask the user to re-invoke the
skill there.

## Workflow

1. **Resolve the credentials**, first match wins: `JSDOTNET_GH_TOKEN`, then
   `COPILOT_GH_ACCOUNT_GITHUB_2E_COM_JSDOTNET`, then the `gh` keyring login for `JSdotNet`.
   Set `GH_TOKEN` only for a token, and only in the shell that runs these commands:

   ```powershell
   $token = $env:JSDOTNET_GH_TOKEN
   if (-not $token) { $token = $env:COPILOT_GH_ACCOUNT_GITHUB_2E_COM_JSDOTNET }
   if ($token) { $env:GH_TOKEN = $token }
   else { Remove-Item Env:GH_TOKEN -ErrorAction SilentlyContinue; gh auth switch -u JSdotNet }
   gh auth status
   ```

   Stop when `gh auth status` reports an error or an account other than `JSdotNet`. Surface the
   exact error and the sources checked.
2. **Push the branch** before creating: `git push --set-upstream origin HEAD`.
3. **Create the pull request.** Write the body to a file outside the repository. Add `--draft`
   unless the user asked for one that is ready for review: in `JSdotNet/ai-plugins`
   `auto-merge.yml` merges any other as soon as its checks pass. Use the plan's branch as
   `--base` for a plan entry, and the default branch otherwise. `JSdotNet/ai-plugins` has no
   pull request template.

   ```powershell
   gh pr create --repo JSdotNet/<repository> --base <base> --head <branch> `
     --title "<title>" --body-file <file>
   Remove-Item Env:GH_TOKEN -ErrorAction SilentlyContinue
   ```

4. **Output the URL.** Always clear `GH_TOKEN`, after a failure too, so no later `gh` call runs
   with these credentials.

If organization authorization or SSO is missing for the token, surface the exact `gh` error and
stop. Never fall back to the built-in tool.
