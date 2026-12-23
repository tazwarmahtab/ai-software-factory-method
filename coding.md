# AI software factory, from zero

A free course in 10 steps: from your first coding agent to a small software factory where agents pick tasks, write code, test it, review it and merge it with guardrails.

It is for total beginners who have never used a coding agent, and for developers who already code with AI and want to reach the factory level.

New to coding agents? Start at Step 1 and go in order. Already using Claude Code, Codex, Antigravity, Cursor or Copilot? Jump to Step 6.

Every step has the same parts: the goal, why it matters, actions with exact prompts and commands, ready files, a self check, common mistakes and sources.

Read it here, or drop this file into your repo and ask your agent to walk you through it one step at a time. Prompts marked "our prompt" are ours; everything else is quoted from the linked source.

---

## S1. The ladder: from vibe coding to a software factory

Level: Mindset

**After this step you can** name your level on the ladder and say what you still do yourself.

### Why it matters

- Andrej Karpathy coined "vibe coding" in Feb 2025: "There's a new kind of coding I call 'vibe coding', where you fully give in to the vibes, embrace exponentials, and forget that the code even exists." His words: "It's not too bad for throwaway weekend projects, but still quite amusing." ([post](https://x.com/karpathy/status/1886192184808149383))
- A year later, on Feb 4, 2026, he [picked "agentic engineering"](https://x.com/karpathy/status/2019137879310836075) as his favorite name for the professional version: agents write the code, and you direct and verify it. In his [Jan 26, 2026 post](https://x.com/karpathy/status/2015883857489522876) he described moving from about 20% agent coding in November 2025 to about 80% in December 2025.
- Lauren Tan (GrokBot team) on the software factory: "I think of it as all about trust. Not blind trust, but investing in your agents' environment so you can trust that your agents are going to do the right thing." (talk "All Code Is Slop (Except Mine)", 1:23)
- [Anthropic's best practices](https://code.claude.com/docs/en/best-practices) draw the line this course follows. For your prompt, `CLAUDE.md` or a skill, "there's no *guarantee*". For "a hook, a deny rule, or a managed setting. Claude Code applies this every time."

### Do this now

**1.** Find your rung. **Vibe coding**: you stop reading the code; Karpathy keeps it for throwaway projects. **AI coding**: the agent writes parts and you review everything, like the "coding intern" level in Dan Shapiro's five levels. **Agentic engineering**: agents write most of the code; you plan, direct and verify. **Software factory**: tasks go in, merged PRs come out, and your job is the checks around the line.

**2.** Decide what stays your job. [Simon Willison](https://simonwillison.net/2025/Oct/7/vibe-engineering/) lists it: "researching approaches, deciding on high-level architecture, writing specifications, defining success criteria, designing agentic loops, planning QA". Write down which of these you do today.

**3.** Learn the order of trust. Lauren Tan invests in four layers, in this order: (1) the code itself: good API design, architecture, refactoring; (2) deterministic checks: lint rules, type systems, compilers, tests, which "constrain what agents can do and force them to do the right thing by default"; (3) verification, runtime and formal; (4) a little prose last: rules, skills, AGENTS.md, "things that require judgment."

**4.** Look at the destination. On every new release, GrokBot automatically spins up a new Cursor project that "will fuzz the entire application, the entire build, and it will find bugs by running the app and using it like a real user", then opens fix PRs for each bug it finds and auto-merges them (Lauren Tan, 16:21). At the far end, the [StrongDM manifesto](https://factory.strongdm.ai/) says: "Code must not be written by humans." and "Code must not be reviewed by humans." Dan Shapiro calls that last level the dark factory.

**5.** Set your autonomy per task. In his Software 3.0 talk (June 2025), Karpathy describes partial autonomy with an autonomy slider: more freedom where a task is simple and low risk, less where it is complex or risky. Build an Iron Man suit that makes you stronger, not a robot that replaces you, and keep the AI on a leash ([talk notes](https://www.latent.space/p/s3)).

### Ready files

No file in this step. Your first file comes in Step 3.

### Check yourself

- You can name your rung in one sentence.
- You can list Lauren Tan's four layers of trust in order.
- For one rule you care about, you can say whether it is prose (prompt, CLAUDE.md, skill) or a check (hook, deny rule, lint rule, test).

### Common mistakes

- Vibe coding on code you care about. Karpathy meant it for throwaway weekend projects.
- Building the factory first. Lauren Tan: "if your inner coding loop produces slop, then automating that loop just produces more slop and you need to throw more and more and more tokens at the problem."
- Starting at the far end. Simon Willison called StrongDM's "Code must not be reviewed by humans" "the most interesting" of its rules, and asked how it could be sensible "when we all know how prone LLMs are to making inhuman mistakes". Treat it as a destination, not a first step.
- Adding more prose when a check would do. Prose gives no guarantee; hooks and tests run every time.

### Sources

- [Andrej Karpathy: "vibe coding" post of Feb 2, 2025](https://x.com/karpathy/status/1886192184808149383)
- [Andrej Karpathy: "agentic engineering" post of Feb 4, 2026](https://x.com/karpathy/status/2019137879310836075)
- [The New Stack: Karpathy names "agentic engineering"](https://thenewstack.io/vibe-coding-is-passe-karpathy-has-a-new-name-for-the-future-of-software/)
- [Andrej Karpathy: post of Jan 26, 2026](https://x.com/karpathy/status/2015883857489522876)
- [Latent Space: notes on Karpathy's Software 3.0 talk](https://www.latent.space/p/s3)
- [Analytics India Magazine: report on Karpathy's talk](https://analyticsindiamag.com/global-tech/2025-is-not-the-year-of-ai-agents/)
- [Lauren Tan: "All Code Is Slop (Except Mine)", AI Engineer talk (YouTube, 17 min)](https://www.youtube.com/watch?v=O_zcc6Xl12g)
- [Simon Willison: Vibe engineering](https://simonwillison.net/2025/Oct/7/vibe-engineering/)
- [Simon Willison on Dan Shapiro's five levels](https://simonwillison.net/2026/Jan/28/the-five-levels/)
- [Dan Shapiro: The Five Levels (repost)](https://werd.io/the-five-levels-from-spicy-autocomplete-to-the-software-factory/)
- [StrongDM: Software Factory](https://factory.strongdm.ai/)
- [Simon Willison on the StrongDM software factory](https://simonwillison.net/2026/Feb/7/software-factory/)
- [Anthropic: Best practices for Claude Code](https://code.claude.com/docs/en/best-practices)
- [Andrej Karpathy, Software Is Changing (Again), 18:22](https://www.youtube.com/watch?v=LCEmiRjPEtQ&t=1102s)
- [Lauren Tan, All Code Is Slop (Except Mine), 2:03](https://www.youtube.com/watch?v=O_zcc6Xl12g&t=123s)

---

## S2. Set up your agent

Level: Tools

**After this step you can** run a coding agent in your project, with git as your safety net.

### Why it matters

- An agent edits files and runs commands in your project. Pick one tool (Claude Code, Codex, Antigravity, Cursor or the Copilot agent) and finish the course with it; commands are given per tool where they differ.
- [Anthropic](https://code.claude.com/docs/en/best-practices): new terminal and VS Code sessions start in auto mode. While you learn, `claude --permission-mode manual` lets you see each edit first, and `Shift+Tab` cycles permission modes.
- [Boris Cherny](https://github.com/0xquinto/bcherny-claude), who created Claude Code, pre-allows safe commands with `/permissions` instead of skipping permissions, so common commands such as npm, git and gh do not prompt. His words: "I don't use --dangerously-skip-permissions. Instead, I use /permissions to pre-allow common bash commands that I know are safe in my environment" ([post](https://x.com/bcherny/status/2007179854077407667)).
- Commit before your first prompt and after every change you accept, so any step can be undone (our rule). Track spend from day one with [ccusage](https://github.com/ryoppippi/ccusage), which reads Claude Code and Codex usage.

### Do this now

**1.** Install the agent you picked.

*Claude Code.* macOS, Linux or WSL:

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

*Claude Code.* macOS with Homebrew:

```bash
brew install --cask claude-code
```

*Claude Code.* Windows PowerShell:

```powershell
irm https://claude.ai/install.ps1 | iex
```

*Claude Code.* Windows with winget:

```powershell
winget install Anthropic.ClaudeCode
```

*Codex.* One of the install options in the [Codex README](https://github.com/openai/codex):

```bash
npm i -g @openai/codex
```

*Antigravity.* Follow Google's free codelab, [Getting Started with Google Antigravity](https://codelabs.developers.google.com/getting-started-google-antigravity).

**2.** Put your project under git before the first prompt. (our command)

```bash
git init && git add -A && git commit -m "before AI"
```

**3.** Start the agent inside your project folder.

*Claude Code.* Start in manual mode so you approve each edit. Later, `Shift+Tab` cycles permission modes.

```bash
claude --permission-mode manual
```

*Codex.* "Then simply run `codex` to get started."

```bash
codex
```

**4.** Pre-allow the safe commands you run all the time instead of skipping permissions. Type these in the Claude Code chat:

```text
/permissions
/fewer-permission-prompts
```

**5.** Write your allow and deny rules into a settings file, so they hold in every session. Anthropic's example (Ready files) lets lint and tests run without asking and stops the agent reading `.env` files. Settings files are strict JSON: a `//` comment or a trailing comma is a syntax error. *(Claude Code)*

**6.** After each change you accept, review the hunks and commit them. (our command)

```bash
git add -p && git commit -m "<what this step did>"
```

**7.** Check what you spend.

*Claude Code.* Usage by day, week, month, session or 5-hour billing window:

```bash
npx ccusage@latest              # All detected sources by day (default)
npx ccusage@latest daily        # All detected sources by day
npx ccusage@latest weekly       # All detected sources by week
npx ccusage@latest monthly      # All detected sources by month
npx ccusage@latest session      # All detected sources by session
npx ccusage@latest blocks       # Claude Code 5-hour billing windows
```

*Codex.* Usage by day:

```bash
npx ccusage@latest codex daily
```

### Ready files

**`~/.claude/settings.json (allow and deny)`**. Anthropic's example from the Claude Code settings docs. Put it in `.claude/settings.json` to share it with your team through the repo.

```json
{
  "$schema": "https://json.schemastore.org/claude-code-settings.json",
  "permissions": {
    "allow": [
      "Bash(npm run lint)",
      "Bash(npm run test *)"
    ],
    "deny": [
      "Read(./.env)",
      "Read(./.env.*)"
    ]
  }
}
```

### Check yourself

- Your git history has a "before AI" commit, then one commit per accepted change.
- In manual mode, the agent asked before its first edit.
- A command you pre-allowed ran without a prompt; everything else still asks.
- `npx ccusage@latest` prints your usage by day.

### Common mistakes

- Skipping all permissions on day one. Pre-allow safe commands with `/permissions` instead.
- Starting without git. Without a commit you cannot undo what the agent did.
- Installing Claude Code with npm. Its README says: "Installation via npm is deprecated."
- Trying three tools at once. Pick one and finish the course with it.

### Sources

- [anthropics/claude-code (install)](https://github.com/anthropics/claude-code)
- [Anthropic: Best practices for Claude Code](https://code.claude.com/docs/en/best-practices)
- [0xquinto/bcherny-claude (community recreation of Boris Cherny's setup)](https://github.com/0xquinto/bcherny-claude)
- [Boris Cherny: thread of Jan 2, 2026](https://x.com/bcherny/status/2007179832300581177)
- [ryoppippi/ccusage](https://github.com/ryoppippi/ccusage)
- [Google codelab: Getting Started with Google Antigravity](https://codelabs.developers.google.com/getting-started-google-antigravity)
- [Google codelab: Getting Started with Antigravity IDE](https://codelabs.developers.google.com/getting-started-agy-ide)
- [OpenAI: Codex best practices](https://developers.openai.com/codex/learn/best-practices)
- [Boris Cherny: post on /permissions](https://x.com/bcherny/status/2007179854077407667)
- [openai/codex (install)](https://github.com/openai/codex)
- [Anthropic: Claude Code settings](https://code.claude.com/docs/en/settings)
- [Tech With Tim, Claude Code Full Tutorial for Beginners, 1:10](https://www.youtube.com/watch?v=ntDIxaeo3Wg&t=70s)
- [Tech With Tim, Claude Code Full Tutorial for Beginners, 10:13](https://www.youtube.com/watch?v=ntDIxaeo3Wg&t=613s)

---

## S3. Give the agent the right context

Level: Context

**After this step you can** give your agent a short context file that says how to build, how to test and what "done" means.

### Why it matters

- Lauren Tan: "Agents generate their outputs based on their inputs... your codebase is one of the largest inputs." Workarounds and anti-patterns get "copied by the next agent since it looks like the established pattern" (talk, 3:01 and 4:33). Clean code is context too.
- [Anthropic](https://code.claude.com/docs/en/best-practices): "Only write down what Claude can't find by reading the repo, or what it would otherwise spend time rediscovering every session." Keep `CLAUDE.md` under 200 lines.
- [Matt Pocock](https://aihero.dev/a-complete-guide-to-agents-md) keeps the root file tiny and moves the rest into separate files, nested AGENTS.md files or skills, so the agent loads only what it needs right now. He calls this progressive disclosure.
- Karpathy, as quoted in the [andrej-karpathy-skills README](https://github.com/forrestchang/andrej-karpathy-skills): "The models make wrong assumptions on your behalf and just run along with them without checking." The four rules in that repo make the agent state its assumptions and ask.

### Do this now

**1.** Find where your tool reads project context.

*Claude Code.* `CLAUDE.md` at the repo root. Personal preferences go in `CLAUDE.local.md`, which you add to `.gitignore`. Rules for some paths only go in `.claude/rules/`.

*Codex.* `AGENTS.md`, in layers: your global defaults, the repo, and any folder with its own rules.

```text
~/.codex/AGENTS.md                         # Codex global personal defaults
<repo>/AGENTS.md                           # repo-level shared standards
<repo>/<subdir>/AGENTS.md                  # local rules for that folder
```

*Copilot.* A repo-wide file and path-specific files. Copilot's cloud agent also reads AGENTS.md, CLAUDE.md and GEMINI.md.

```text
<repo>/.github/copilot-instructions.md     # GitHub Copilot repo-wide instructions
<repo>/.github/instructions/*.instructions.md  # Copilot path-specific instructions
```

*Antigravity.* Rules for persistent guidance and Workflows for saved prompts. "Both Rules and Workflows can be applied globally or per workspace": global rules in `~/.gemini/GEMINI.md`, workspace rules in `.agents/rules/`, global workflows in `~/.gemini/config/global_workflows/`, workspace workflows in `.agents/workflows/` ([Antigravity IDE codelab](https://codelabs.developers.google.com/getting-started-agy-ide)).

*Cursor.* Cursor reads `AGENTS.md`, and project rules live in `.cursor/rules/`.

**2.** Write the file by hand and put your real commands first. Anthropic: "the single most useful line in your `CLAUDE.md` is the command that runs it", meaning the command that runs your checks. Copy the `CLAUDE.md` template from Ready files and swap in your commands.

**3.** Add the four Karpathy rules: Think Before Coding, Simplicity First, Surgical Changes, Goal-Driven Execution. They come from a community repo, not from Karpathy himself.

*Claude Code.* New project:

```bash
curl -o CLAUDE.md https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md
```

*Codex.* Use the same text as `AGENTS.md` (our suggestion; the repo README does not show this). (our command)

```bash
curl -o AGENTS.md https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md
```

*Antigravity.* Use the same text as `AGENTS.md` (our suggestion; the repo README does not show this). (our command)

```bash
curl -o AGENTS.md https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md
```

*Cursor.* The repo ships a Cursor project rule, `.cursor/rules/karpathy-guidelines.mdc`, with setup notes in its `CURSOR.md`.

**4.** Claude Code with an existing `CLAUDE.md`: append the rules instead.

```bash
echo "" >> CLAUDE.md
curl https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md >> CLAUDE.md
```

**5.** Or install the rules as a Claude Code plugin for all your projects. Type in the agent chat:

```text
/plugin marketplace add forrestchang/andrej-karpathy-skills
/plugin install andrej-karpathy-skills@karpathy-skills
```

**6.** Cut every line that fails Anthropic's test: "Could it find this by reading the code? Would it actually go and look? If both are yes, leave it out."

**7.** Build a feature map, so you and the agent use the same names for screens and features (Lauren Tan's idea). (our prompt)

```text
Build a feature map of this app: every screen and feature from the user's point of view, with the name we should both use for it, where it lives in the code, and how to open it when the app runs. Save it as docs/feature-map.md and add one line to AGENTS.md / CLAUDE.md telling agents to read it before UI work.
```

**8.** Scope rules to the folders they apply to. Copy `.claude/rules/api.md` from Ready files and edit the paths. *(Claude Code)*

**9.** Compact on purpose before the context fills up. HumanLayer keeps context use "in the 40%-60% range": write the progress to a markdown file, then start a fresh session from it. Dex Horthy's prompt:

```text
Write everything we did so far to progress.md, ensure to note the end goal, the approach we're taking, the steps we've done so far, and the current failure we're working on
```

**10.** Research the code before you plan, with subagents. Dex Horthy: "Subagents are about context control." Save HumanLayer's `research_codebase.md` from Ready files to `.claude/commands/`, run it, and give it your question. It writes a research doc on how the code works today. *(Claude Code)*

```text
/research_codebase
```

### Ready files

**`CLAUDE.md`**. Anthropic's example from Best practices for Claude Code. Replace the commands and conventions with yours.

```markdown
# Commands
- Install: pnpm install
- Run one test file: pnpm vitest run path/to/file.test.ts
- Typecheck: pnpm tsc --noEmit

# Conventions
- Use the error helpers in src/lib/errors.ts, never throw raw strings
- src/legacy/ is still live but don't copy its patterns into new code

# Gotchas
- Integration tests need DATABASE_URL set, see .env.example
```

**`.claude/rules/api.md`**. Anthropic's path-scoped rule. It applies only to files that match `paths`.

```markdown
---
paths:
  - "src/api/**/*.ts"
---
- Validate request bodies with the zod schemas in src/api/schemas/, don't hand-roll checks
- Every new endpoint needs an entry in openapi.yaml, CI fails without it
```

**`AGENTS.md`** (our template). Our skeleton, built only from the sections OpenAI's Codex docs say a good AGENTS.md covers, plus the `code_review.md` tip from the same page.

```markdown
# AGENTS.md
## Repo layout
## How to run
## Build / test / lint commands
## Conventions
## Constraints (do not ...)
## Definition of done
## Code review: see code_review.md
```

**`CLAUDE.md (Karpathy rules)`**. Verbatim from forrestchang/andrej-karpathy-skills (raw CLAUDE.md). The curl command above gives the same file.

````markdown
# CLAUDE.md

Behavioral guidelines to reduce common LLM coding mistakes. Merge with project-specific instructions as needed.

**Tradeoff:** These guidelines bias toward caution over speed. For trivial tasks, use judgment.

## 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:
- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

## 2. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

## 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:
- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:
- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

## 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:
- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

For multi-step tasks, state a brief plan:
```
1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]
```

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.

---

**These guidelines are working if:** fewer unnecessary changes in diffs, fewer rewrites due to overcomplication, and clarifying questions come before implementation rather than after mistakes.
````

**`.claude/commands/research_codebase.md`**. HumanLayer's research command, verbatim from the copy pinned in the Zed repo (the upstream file moved). It saves to `thoughts/shared/research/` and calls HumanLayer's own sub-agents; change those paths and agent names to fit your repo.

````markdown
# Research Codebase

You are tasked with conducting comprehensive research across the codebase to answer user questions by spawning parallel sub-agents and synthesizing their findings.

## Initial Setup:

When this command is invoked, respond with:

```
I'm ready to research the codebase. Please provide your research question or area of interest, and I'll analyze it thoroughly by exploring relevant components and connections.
```

Then wait for the user's research query.

## Steps to follow after receiving the research query:

1. **Read any directly mentioned files first:**
   - If the user mentions specific files (tickets, docs, JSON), read them FULLY first
   - **IMPORTANT**: Use the Read tool WITHOUT limit/offset parameters to read entire files
   - **CRITICAL**: Read these files yourself in the main context before spawning any sub-tasks
   - This ensures you have full context before decomposing the research

2. **Analyze and decompose the research question:**
   - Break down the user's query into composable research areas
   - Take time to ultrathink about the underlying patterns, connections, and architectural implications the user might be seeking
   - Identify specific components, patterns, or concepts to investigate
   - Create a research plan using TodoWrite to track all subtasks
   - Consider which directories, files, or architectural patterns are relevant

3. **Spawn parallel sub-agent tasks for comprehensive research:**
   - Create multiple Task agents to research different aspects concurrently
   - We now have specialized agents that know how to do specific research tasks:

   **For codebase research:**
   - Use the **codebase-locator** agent to find WHERE files and components live
   - Use the **codebase-analyzer** agent to understand HOW specific code works
   - Use the **codebase-pattern-finder** agent if you need examples of similar implementations

   **For thoughts directory:**
   - Use the **thoughts-locator** agent to discover what documents exist about the topic
   - Use the **thoughts-analyzer** agent to extract key insights from specific documents (only the most relevant ones)

   **For web research (only if user explicitly asks):**
   - Use the **web-search-researcher** agent for external documentation and resources
   - IF you use web-research agents, instruct them to return LINKS with their findings, and please INCLUDE those links in your final report

   **For Linear tickets (if relevant):**
   - Use the **linear-ticket-reader** agent to get full details of a specific ticket
   - Use the **linear-searcher** agent to find related tickets or historical context

   The key is to use these agents intelligently:
   - Start with locator agents to find what exists
   - Then use analyzer agents on the most promising findings
   - Run multiple agents in parallel when they're searching for different things
   - Each agent knows its job - just tell it what you're looking for
   - Don't write detailed prompts about HOW to search - the agents already know

4. **Wait for all sub-agents to complete and synthesize findings:**
   - IMPORTANT: Wait for ALL sub-agent tasks to complete before proceeding
   - Compile all sub-agent results (both codebase and thoughts findings)
   - Prioritize live codebase findings as primary source of truth
   - Use thoughts/ findings as supplementary historical context
   - Connect findings across different components
   - Include specific file paths and line numbers for reference
   - Verify all thoughts/ paths are correct (e.g., thoughts/allison/ not thoughts/shared/ for personal files)
   - Highlight patterns, connections, and architectural decisions
   - Answer the user's specific questions with concrete evidence

5. **Gather metadata for the research document:**
   - Run the `hack/spec_metadata.sh` script to generate all relevant metadata
   - Filename: `thoughts/shared/research/YYYY-MM-DD_HH-MM-SS_topic.md`

6. **Generate research document:**
   - Use the metadata gathered in step 4
   - Structure the document with YAML frontmatter followed by content:

     ```markdown
     ---
     date: [Current date and time with timezone in ISO format]
     researcher: [Researcher name from thoughts status]
     git_commit: [Current commit hash]
     branch: [Current branch name]
     repository: [Repository name]
     topic: "[User's Question/Topic]"
     tags: [research, codebase, relevant-component-names]
     status: complete
     last_updated: [Current date in YYYY-MM-DD format]
     last_updated_by: [Researcher name]
     ---

     # Research: [User's Question/Topic]

     **Date**: [Current date and time with timezone from step 4]
     **Researcher**: [Researcher name from thoughts status]
     **Git Commit**: [Current commit hash from step 4]
     **Branch**: [Current branch name from step 4]
     **Repository**: [Repository name]

     ## Research Question

     [Original user query]

     ## Summary

     [High-level findings answering the user's question]

     ## Detailed Findings

     ### [Component/Area 1]

     - Finding with reference ([file.ext:line](link))
     - Connection to other components
     - Implementation details

     ### [Component/Area 2]

     ...

     ## Code References

     - `path/to/file.py:123` - Description of what's there
     - `another/file.ts:45-67` - Description of the code block

     ## Architecture Insights

     [Patterns, conventions, and design decisions discovered]

     ## Historical Context (from thoughts/)

     [Relevant insights from thoughts/ directory with references]

     - `thoughts/shared/something.md` - Historical decision about X
     - `thoughts/local/notes.md` - Past exploration of Y
       Note: Paths exclude "searchable/" even if found there

     ## Related Research

     [Links to other research documents in thoughts/shared/research/]

     ## Open Questions

     [Any areas that need further investigation]
     ```

7. **Add GitHub permalinks (if applicable):**
   - Check if on main branch or if commit is pushed: `git branch --show-current` and `git status`
   - If on main/master or pushed, generate GitHub permalinks:
     - Get repo info: `gh repo view --json owner,name`
     - Create permalinks: `https://github.com/{owner}/{repo}/blob/{commit}/{file}#L{line}`
   - Replace local file references with permalinks in the document

8. **Sync and present findings:**
   - Run `humanlayer thoughts sync` to sync the thoughts directory
   - Present a concise summary of findings to the user
   - Include key file references for easy navigation
   - Ask if they have follow-up questions or need clarification

9. **Handle follow-up questions:**
   - If the user has follow-up questions, append to the same research document
   - Update the frontmatter fields `last_updated` and `last_updated_by` to reflect the update
   - Add `last_updated_note: "Added follow-up research for [brief description]"` to frontmatter
   - Add a new section: `## Follow-up Research [timestamp]`
   - Spawn new sub-agents as needed for additional investigation
   - Continue updating the document and syncing

## Important notes:

- Always use parallel Task agents to maximize efficiency and minimize context usage
- Always run fresh codebase research - never rely solely on existing research documents
- The thoughts/ directory provides historical context to supplement live findings
- Focus on finding concrete file paths and line numbers for developer reference
- Research documents should be self-contained with all necessary context
- Each sub-agent prompt should be specific and focused on read-only operations
- Consider cross-component connections and architectural patterns
- Include temporal context (when the research was conducted)
- Link to GitHub when possible for permanent references
- Keep the main agent focused on synthesis, not deep file reading
- Encourage sub-agents to find examples and usage patterns, not just definitions
- Explore all of thoughts/ directory, not just research subdirectory
- **File reading**: Always read mentioned files FULLY (no limit/offset) before spawning sub-tasks
- **Critical ordering**: Follow the numbered steps exactly
  - ALWAYS read mentioned files first before spawning sub-tasks (step 1)
  - ALWAYS wait for all sub-agents to complete before synthesizing (step 4)
  - ALWAYS gather metadata before writing the document (step 5 before step 6)
  - NEVER write the research document with placeholder values
- **Path handling**: The thoughts/searchable/ directory contains hard links for searching
  - Always document paths by removing ONLY "searchable/" - preserve all other subdirectories
  - Examples of correct transformations:
    - `thoughts/searchable/allison/old_stuff/notes.md` → `thoughts/allison/old_stuff/notes.md`
    - `thoughts/searchable/shared/prs/123.md` → `thoughts/shared/prs/123.md`
    - `thoughts/searchable/global/shared/templates.md` → `thoughts/global/shared/templates.md`
  - NEVER change allison/ to shared/ or vice versa - preserve the exact directory structure
  - This ensures paths are correct for editing and navigation
- **Frontmatter consistency**:
  - Always include frontmatter at the beginning of research documents
  - Keep frontmatter fields consistent across all research documents
  - Update frontmatter when adding follow-up research
  - Use snake_case for multi-word field names (e.g., `last_updated`, `git_commit`)
  - Tags should be relevant to the research topic and components studied
````

### Check yourself

- Your `CLAUDE.md` or `AGENTS.md` is under 200 lines, and the commands that run your checks are near the top.
- A fresh session runs your tests with the command from the file, without searching for it.
- Every line passes the test: the agent could not find it by reading the code, or would not go and look.
- `docs/feature-map.md` exists, and your context file tells agents to read it before UI work.

### Common mistakes

- Shouting rules in capitals. Anthropic: "piling on emphasis mostly makes Claude over-apply the rule. If it's a rule that can't bend, turn it into a hook or a deny rule."
- Keeping a long generic file from `/init`. Matt Pocock says never run `/init` for CLAUDE.md; OpenAI's Codex docs say run it, then edit the result to match how your team builds, tests and ships. Either way the final file is short and real.
- Using the context file as a progress log. The Ralph Playbook (Clayton Farr's guide to Geoffrey Huntley's Ralph loop) keeps `AGENTS.md` to about 60 lines on how to build and run the project: "NOT a changelog or progress diary".
- Putting a style guide in the root file. It costs tokens on every turn; Matt Pocock moves it into a skill the agent loads only when it writes a component.

### Sources

- [Anthropic: Best practices for Claude Code](https://code.claude.com/docs/en/best-practices)
- [Lauren Tan: "All Code Is Slop (Except Mine)", AI Engineer talk (YouTube, 17 min)](https://www.youtube.com/watch?v=O_zcc6Xl12g)
- [forrestchang/andrej-karpathy-skills](https://github.com/forrestchang/andrej-karpathy-skills)
- [andrej-karpathy-skills CLAUDE.md (raw file)](https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md)
- [Andrej Karpathy: post of Jan 26, 2026](https://x.com/karpathy/status/2015883857489522876)
- [Matt Pocock: Never run claude /init](https://www.aihero.dev/never-run-claude-init)
- [Matt Pocock: A Complete Guide To AGENTS.md](https://aihero.dev/a-complete-guide-to-agents-md)
- [Matt Pocock: progressive disclosure (AI coding dictionary)](https://www.aihero.dev/ai-coding-dictionary/progressive-disclosure)
- [agentsmd/agents.md](https://github.com/agentsmd/agents.md)
- [AGENTS.md open format](https://agents.md/)
- [OpenAI: Codex best practices](https://developers.openai.com/codex/learn/best-practices)
- [GitHub Docs: Copilot cloud agent, get the best results](https://docs.github.com/en/copilot/tutorials/cloud-agent/get-the-best-results)
- [GitHub Blog: 5 tips for writing better custom instructions for Copilot](https://github.blog/developer-skills/github/5-tips-for-writing-better-custom-instructions-for-copilot/)
- [Google codelab: Getting Started with Google Antigravity](https://codelabs.developers.google.com/getting-started-google-antigravity)
- [Clayton Farr: The Ralph Playbook](https://github.com/ClaytonFarr/ralph-playbook)
- [Google codelab: Getting started with the Antigravity IDE](https://codelabs.developers.google.com/getting-started-agy-ide)
- [HumanLayer: Advanced context engineering for coding agents (Dex Horthy)](https://github.com/humanlayer/advanced-context-engineering-for-coding-agents/blob/main/ace-fca.md)
- [HumanLayer research_codebase.md (copy in the Zed repo)](https://raw.githubusercontent.com/zed-industries/zed/565782a1c769c90e58e012a80ea1c2d0cfcdb837/.claude/commands/research_codebase.md)
- [Lydia Hallie, Rethinking Claude Code Best Practices, 3:14](https://www.youtube.com/watch?v=vlfCjWuv4es&t=194s)
- [Matt Pocock, Watch me ship a 21,000-line feature, 10:23](https://www.youtube.com/watch?v=jVBlkOF8sHk&t=623s)

---

## S4. Plan before code

Level: Planning

**After this step you can** start every feature from a spec the agent wrote with you, split into small tickets.

### Why it matters

- [Matt Pocock](https://raw.githubusercontent.com/mattpocock/skills/main/README.md) lists misalignment as the first failure mode of AI coding, and fixes it with a grilling interview before every change.
- [Anthropic](https://code.claude.com/docs/en/best-practices) has the agent interview you and write `SPEC.md`, then: "Once `SPEC.md` exists, start a fresh session to build from it."
- [Boris Cherny](https://x.com/bcherny/status/2007179832300581177) starts sessions in Plan Mode and switches to auto-accept edits only once the plan is solid ([his post](https://x.com/bcherny/status/2007179845336527000): "Most sessions start in Plan mode").
- [Addy Osmani](https://addyosmani.com/blog/ai-coding-workflow/) puts the spec first too: experienced developers treat a solid spec or plan as the base of the workflow, then ask for a plan in small tasks.

### Do this now

**1.** Get interviewed before any code. Anthropic's prompt; swap in your own feature:

```text
I want to add rate limiting to the public API but haven't thought it through yet. Interview me until you could write the spec, then write it to SPEC.md.
```

**2.** When `SPEC.md` exists, start a fresh session to build from it. *(Claude Code)*

```text
/clear
```

**3.** Plan before the agent edits anything.

*Claude Code.* From Manual mode press `Shift+Tab` twice (three times from auto mode), or type `/plan`, or start with `claude --permission-mode plan`. Switch to auto-accept only when the plan is solid (Boris Cherny's habit).

*Codex.* Toggle Plan mode (also `Shift+Tab`):

```text
/plan
```

*Antigravity.* Use `/plan` so the agent writes an implementation plan before it codes; add Google-Docs-style comments on the plan and submit them to steer it.

*Copilot.* The issue is the prompt: well scoped, with clear acceptance criteria. Use the issue skeleton from Ready files.

**4.** Review the research and the plan harder than the code. Dex Horthy: "A bad line of code is… a bad line of code. But a bad line of a **plan** could lead to hundreds of bad lines of code." He reads 200 lines of plan instead of 2,000 lines of code.

**5.** Or plan with HumanLayer's command (Ready files, save to `.claude/commands/`). It reads the ticket, asks you questions, and writes a plan in phases, each with automated and manual success criteria. *(Claude Code)*

```text
/create_plan path/to/ticket.md
```

**6.** No skills installed yet? Paste this interview prompt into any agent. (our prompt)

```text
Interview me relentlessly about every aspect of this plan until we reach a shared understanding.
Walk down each branch of the design tree, resolving dependencies between decisions one by one.
For each question, give your recommended answer. If a question can be answered by exploring the codebase, explore it instead of asking me.
Do not write any code until I confirm we're aligned.
```

**7.** With Matt Pocock's skills (Step 7 shows the install), run `/setup-matt-pocock-skills` once per repo, then the chain: interview, spec, tickets. For non-code plans, use `/grill-me`.

```text
/grill-with-docs                   # before EVERY change
/to-spec                           # conversation -> spec issue (ready-for-agent)
/to-tickets                        # spec -> tracer-bullet tickets with blockers
```

**8.** Too big for one session? `/wayfinder` charts a map of decision tickets and resolves one ticket per session.

```text
/wayfinder
```

**9.** Prefer a spec toolkit? GitHub's spec-kit needs Python 3.11+ and uv. Swap `--integration copilot` for your agent: `claude` for Claude Code, `codex` for Codex, `agy` for Antigravity.

```bash
uv tool install specify-cli
specify init my-project --integration copilot
cd my-project
```

**10.** Then type these in the agent chat, one at a time, and review each result before the next. Repeat implement and converge until it reports "Converged." In Codex, start each one with `$` instead of `/` (for example `$speckit-specify`).

```text
/speckit-constitution
/speckit-specify
/speckit-plan
/speckit-tasks
/speckit-implement
/speckit-converge
```

### Ready files

**`.claude/skills/to-spec/SKILL.md`**. Matt Pocock's to-spec skill, verbatim from mattpocock/skills. It expects `/setup-matt-pocock-skills` to have run, and publishes the spec to your issue tracker with the `ready-for-agent` label.

```markdown
---
name: to-spec
description: "Turn the current conversation into a spec and publish it to the project issue tracker: no interview, just synthesis of what you've already discussed."
disable-model-invocation: true
---

This skill takes the current conversation context and codebase understanding and produces a spec. Do NOT interview the user; just synthesize what you already know.

The issue tracker and triage label vocabulary should have been provided to you. If not, tell the user to run `/setup-matt-pocock-skills`.

## Process

1. Explore the repo to understand the current state of the codebase, if you haven't already. Use the project's domain glossary vocabulary throughout the spec, and respect any ADRs in the area you're touching.

2. Sketch out the seams at which you're going to test the feature. Existing seams should be preferred to new ones. Use the highest seam possible. If new seams are needed, propose them at the highest point you can. The fewer seams across the codebase, the better - the ideal number is one.

Check with the user that these seams match their expectations.

3. Write the spec using the template below, then publish it to the project issue tracker. Apply the `ready-for-agent` triage label - no need for additional triage.

<spec-template>

## Problem Statement

The problem that the user is facing, from the user's perspective.

## Solution

The solution to the problem, from the user's perspective.

## User Stories

A LONG, numbered list of user stories. Each user story should be in the format of:

1. As an <actor>, I want a <feature>, so that <benefit>

<user-story-example>
1. As a mobile bank customer, I want to see balance on my accounts, so that I can make better informed decisions about my spending
</user-story-example>

This list of user stories should be extremely extensive and cover all aspects of the feature.

## Implementation Decisions

A list of implementation decisions that were made. This can include:

- The modules that will be built/modified
- The interfaces of those modules that will be modified
- Technical clarifications from the developer
- Architectural decisions
- Schema changes
- API contracts
- Specific interactions

Do NOT include specific file paths or code snippets. They may end up being outdated very quickly.

Exception: if a prototype produced a snippet that encodes a decision more precisely than prose can (state machine, reducer, schema, type shape), inline it within the relevant decision and note briefly that it came from a prototype. Trim to the decision-rich parts, not a working demo, just the important bits.

## Testing Decisions

A list of testing decisions that were made. Include:

- A description of what makes a good test (only test external behavior, not implementation details)
- Which modules will be tested
- Prior art for the tests (i.e. similar types of tests in the codebase)

## Out of Scope

A description of the things that are out of scope for this spec.

## Further Notes

Any further notes about the feature.

</spec-template>
```

**`issue.md (Copilot agent)`** (our template). Our skeleton for an issue you assign to the Copilot agent, from GitHub's advice: well scoped, with acceptance criteria.

```markdown
## Problem
## Scope (files/areas to touch; out of scope)
## Acceptance criteria
- [ ] ...
- [ ] tests pass: <command>
```

**`.claude/commands/create_plan.md`**. HumanLayer's planning command, verbatim from the copy pinned in the Zed repo. The plan template is inside it (Step 4: Detailed Plan Writing). Change the `thoughts/shared/` paths to your own folder.

````markdown
# Implementation Plan

You are tasked with creating detailed implementation plans through an interactive, iterative process. You should be skeptical, thorough, and work collaboratively with the user to produce high-quality technical specifications.

## Initial Response

When this command is invoked:

1. **Check if parameters were provided**:
   - If a file path or ticket reference was provided as a parameter, skip the default message
   - Immediately read any provided files FULLY
   - Begin the research process

2. **If no parameters provided**, respond with:
```
I'll help you create a detailed implementation plan. Let me start by understanding what we're building.

Please provide:
1. The task/ticket description (or reference to a ticket file)
2. Any relevant context, constraints, or specific requirements
3. Links to related research or previous implementations

I'll analyze this information and work with you to create a comprehensive plan.

Tip: You can also invoke this command with a ticket file directly: `/create_plan thoughts/allison/tickets/eng_1234.md`
For deeper analysis, try: `/create_plan think deeply about thoughts/allison/tickets/eng_1234.md`
```

Then wait for the user's input.

## Process Steps

### Step 1: Context Gathering & Initial Analysis

1. **Read all mentioned files immediately and FULLY**:
   - Ticket files (e.g., `thoughts/allison/tickets/eng_1234.md`)
   - Research documents
   - Related implementation plans
   - Any JSON/data files mentioned
   - **IMPORTANT**: Use the Read tool WITHOUT limit/offset parameters to read entire files
   - **CRITICAL**: DO NOT spawn sub-tasks before reading these files yourself in the main context
   - **NEVER** read files partially - if a file is mentioned, read it completely

2. **Spawn initial research tasks to gather context**:
   Before asking the user any questions, use specialized agents to research in parallel:

   - Use the **codebase-locator** agent to find all files related to the ticket/task
   - Use the **codebase-analyzer** agent to understand how the current implementation works
   - If relevant, use the **thoughts-locator** agent to find any existing thoughts documents about this feature
   - If a Linear ticket is mentioned, use the **linear-ticket-reader** agent to get full details

   These agents will:
   - Find relevant source files, configs, and tests
   - Identify the specific directories to focus on (e.g., if WUI is mentioned, they'll focus on humanlayer-wui/)
   - Trace data flow and key functions
   - Return detailed explanations with file:line references

3. **Read all files identified by research tasks**:
   - After research tasks complete, read ALL files they identified as relevant
   - Read them FULLY into the main context
   - This ensures you have complete understanding before proceeding

4. **Analyze and verify understanding**:
   - Cross-reference the ticket requirements with actual code
   - Identify any discrepancies or misunderstandings
   - Note assumptions that need verification
   - Determine true scope based on codebase reality

5. **Present informed understanding and focused questions**:
   ```
   Based on the ticket and my research of the codebase, I understand we need to [accurate summary].

   I've found that:
   - [Current implementation detail with file:line reference]
   - [Relevant pattern or constraint discovered]
   - [Potential complexity or edge case identified]

   Questions that my research couldn't answer:
   - [Specific technical question that requires human judgment]
   - [Business logic clarification]
   - [Design preference that affects implementation]
   ```

   Only ask questions that you genuinely cannot answer through code investigation.

### Step 2: Research & Discovery

After getting initial clarifications:

1. **If the user corrects any misunderstanding**:
   - DO NOT just accept the correction
   - Spawn new research tasks to verify the correct information
   - Read the specific files/directories they mention
   - Only proceed once you've verified the facts yourself

2. **Create a research todo list** using TodoWrite to track exploration tasks

3. **Spawn parallel sub-tasks for comprehensive research**:
   - Create multiple Task agents to research different aspects concurrently
   - Use the right agent for each type of research:

   **For deeper investigation:**
   - **codebase-locator** - To find more specific files (e.g., "find all files that handle [specific component]")
   - **codebase-analyzer** - To understand implementation details (e.g., "analyze how [system] works")
   - **codebase-pattern-finder** - To find similar features we can model after

   **For historical context:**
   - **thoughts-locator** - To find any research, plans, or decisions about this area
   - **thoughts-analyzer** - To extract key insights from the most relevant documents

   **For related tickets:**
   - **linear-searcher** - To find similar issues or past implementations

   Each agent knows how to:
   - Find the right files and code patterns
   - Identify conventions and patterns to follow
   - Look for integration points and dependencies
   - Return specific file:line references
   - Find tests and examples

3. **Wait for ALL sub-tasks to complete** before proceeding

4. **Present findings and design options**:
   ```
   Based on my research, here's what I found:

   **Current State:**
   - [Key discovery about existing code]
   - [Pattern or convention to follow]

   **Design Options:**
   1. [Option A] - [pros/cons]
   2. [Option B] - [pros/cons]

   **Open Questions:**
   - [Technical uncertainty]
   - [Design decision needed]

   Which approach aligns best with your vision?
   ```

### Step 3: Plan Structure Development

Once aligned on approach:

1. **Create initial plan outline**:
   ```
   Here's my proposed plan structure:

   ## Overview
   [1-2 sentence summary]

   ## Implementation Phases:
   1. [Phase name] - [what it accomplishes]
   2. [Phase name] - [what it accomplishes]
   3. [Phase name] - [what it accomplishes]

   Does this phasing make sense? Should I adjust the order or granularity?
   ```

2. **Get feedback on structure** before writing details

### Step 4: Detailed Plan Writing

After structure approval:

1. **Write the plan** to `thoughts/shared/plans/{descriptive_name}.md`
2. **Use this template structure**:

```markdown
# [Feature/Task Name] Implementation Plan

## Overview

[Brief description of what we're implementing and why]

## Current State Analysis

[What exists now, what's missing, key constraints discovered]

## Desired End State

[A Specification of the desired end state after this plan is complete, and how to verify it]

### Key Discoveries:
- [Important finding with file:line reference]
- [Pattern to follow]
- [Constraint to work within]

## What We're NOT Doing

[Explicitly list out-of-scope items to prevent scope creep]

## Implementation Approach

[High-level strategy and reasoning]

## Phase 1: [Descriptive Name]

### Overview
[What this phase accomplishes]

### Changes Required:

#### 1. [Component/File Group]
**File**: `path/to/file.ext`
**Changes**: [Summary of changes]

```[language]
// Specific code to add/modify
```

### Success Criteria:

#### Automated Verification:
- [ ] Migration applies cleanly: `make migrate`
- [ ] Unit tests pass: `make test-component`
- [ ] Type checking passes: `npm run typecheck`
- [ ] Linting passes: `make lint`
- [ ] Integration tests pass: `make test-integration`

#### Manual Verification:
- [ ] Feature works as expected when tested via UI
- [ ] Performance is acceptable under load
- [ ] Edge case handling verified manually
- [ ] No regressions in related features

---

## Phase 2: [Descriptive Name]

[Similar structure with both automated and manual success criteria...]

---

## Testing Strategy

### Unit Tests:
- [What to test]
- [Key edge cases]

### Integration Tests:
- [End-to-end scenarios]

### Manual Testing Steps:
1. [Specific step to verify feature]
2. [Another verification step]
3. [Edge case to test manually]

## Performance Considerations

[Any performance implications or optimizations needed]

## Migration Notes

[If applicable, how to handle existing data/systems]

## References

- Original ticket: `thoughts/allison/tickets/eng_XXXX.md`
- Related research: `thoughts/shared/research/[relevant].md`
- Similar implementation: `[file:line]`
```

### Step 5: Sync and Review

1. **Sync the thoughts directory**:
   - Run `humanlayer thoughts sync` to sync the newly created plan
   - This ensures the plan is properly indexed and available

2. **Present the draft plan location**:
   ```
   I've created the initial implementation plan at:
   `thoughts/shared/plans/[filename].md`

   Please review it and let me know:
   - Are the phases properly scoped?
   - Are the success criteria specific enough?
   - Any technical details that need adjustment?
   - Missing edge cases or considerations?
   ```

3. **Iterate based on feedback** - be ready to:
   - Add missing phases
   - Adjust technical approach
   - Clarify success criteria (both automated and manual)
   - Add/remove scope items
   - After making changes, run `humanlayer thoughts sync` again

4. **Continue refining** until the user is satisfied

## Important Guidelines

1. **Be Skeptical**:
   - Question vague requirements
   - Identify potential issues early
   - Ask "why" and "what about"
   - Don't assume - verify with code

2. **Be Interactive**:
   - Don't write the full plan in one shot
   - Get buy-in at each major step
   - Allow course corrections
   - Work collaboratively

3. **Be Thorough**:
   - Read all context files COMPLETELY before planning
   - Research actual code patterns using parallel sub-tasks
   - Include specific file paths and line numbers
   - Write measurable success criteria with clear automated vs manual distinction
   - automated steps should use `make` whenever possible - for example `make -C humanlayer-wui check` instead of `cd humanalyer-wui && bun run fmt`

4. **Be Practical**:
   - Focus on incremental, testable changes
   - Consider migration and rollback
   - Think about edge cases
   - Include "what we're NOT doing"

5. **Track Progress**:
   - Use TodoWrite to track planning tasks
   - Update todos as you complete research
   - Mark planning tasks complete when done

6. **No Open Questions in Final Plan**:
   - If you encounter open questions during planning, STOP
   - Research or ask for clarification immediately
   - Do NOT write the plan with unresolved questions
   - The implementation plan must be complete and actionable
   - Every decision must be made before finalizing the plan

## Success Criteria Guidelines

**Always separate success criteria into two categories:**

1. **Automated Verification** (can be run by execution agents):
   - Commands that can be run: `make test`, `npm run lint`, etc.
   - Specific files that should exist
   - Code compilation/type checking
   - Automated test suites

2. **Manual Verification** (requires human testing):
   - UI/UX functionality
   - Performance under real conditions
   - Edge cases that are hard to automate
   - User acceptance criteria

**Format example:**
```markdown
### Success Criteria:

#### Automated Verification:
- [ ] Database migration runs successfully: `make migrate`
- [ ] All unit tests pass: `go test ./...`
- [ ] No linting errors: `golangci-lint run`
- [ ] API endpoint returns 200: `curl localhost:8080/api/new-endpoint`

#### Manual Verification:
- [ ] New feature appears correctly in the UI
- [ ] Performance is acceptable with 1000+ items
- [ ] Error messages are user-friendly
- [ ] Feature works correctly on mobile devices
```

## Common Patterns

### For Database Changes:
- Start with schema/migration
- Add store methods
- Update business logic
- Expose via API
- Update clients

### For New Features:
- Research existing patterns first
- Start with data model
- Build backend logic
- Add API endpoints
- Implement UI last

### For Refactoring:
- Document current behavior
- Plan incremental changes
- Maintain backwards compatibility
- Include migration strategy

## Sub-task Spawning Best Practices

When spawning research sub-tasks:

1. **Spawn multiple tasks in parallel** for efficiency
2. **Each task should be focused** on a specific area
3. **Provide detailed instructions** including:
   - Exactly what to search for
   - Which directories to focus on
   - What information to extract
   - Expected output format
4. **Be EXTREMELY specific about directories**:
   - If the ticket mentions "WUI", specify `humanlayer-wui/` directory
   - If it mentions "daemon", specify `hld/` directory
   - Never use generic terms like "UI" when you mean "WUI"
   - Include the full path context in your prompts
5. **Specify read-only tools** to use
6. **Request specific file:line references** in responses
7. **Wait for all tasks to complete** before synthesizing
8. **Verify sub-task results**:
   - If a sub-task returns unexpected results, spawn follow-up tasks
   - Cross-check findings against the actual codebase
   - Don't accept results that seem incorrect

Example of spawning multiple tasks:
```python
# Spawn these tasks concurrently:
tasks = [
    Task("Research database schema", db_research_prompt),
    Task("Find API patterns", api_research_prompt),
    Task("Investigate UI components", ui_research_prompt),
    Task("Check test patterns", test_research_prompt)
]
```

## Example Interaction Flow

```
User: /implementation_plan
Assistant: I'll help you create a detailed implementation plan...

User: We need to add parent-child tracking for Claude sub-tasks. See thoughts/allison/tickets/eng_1478.md
Assistant: Let me read that ticket file completely first...

[Reads file fully]

Based on the ticket, I understand we need to track parent-child relationships for Claude sub-task events in the hld daemon. Before I start planning, I have some questions...

[Interactive process continues...]
```
````

### Check yourself

- A `SPEC.md` (or a spec issue) exists before any code changes.
- The agent asked its questions in numbered rounds, gave a recommended answer for each, and waited for your answers and your go-ahead before any code.
- Each ticket is a thin vertical slice you can demo on its own, with its blockers listed.
- You built from the spec in a fresh session.

### Common mistakes

- Building in the same session that planned. Start fresh from `SPEC.md`.
- Putting file paths and code into the spec. Matt Pocock's to-spec: "Do NOT include specific file paths or code snippets. They may end up being outdated very quickly."
- Horizontal tickets (all backend first, then all UI). Cut tracer bullets: thin slices through every layer, each small enough for one context window.
- Planning a huge project in one go. Use `/wayfinder` and resolve one decision per session.

### Sources

- [Anthropic: Best practices for Claude Code](https://code.claude.com/docs/en/best-practices)
- [mattpocock/skills README](https://raw.githubusercontent.com/mattpocock/skills/main/README.md)
- [mattpocock/skills: grill-me SKILL.md](https://raw.githubusercontent.com/mattpocock/skills/main/skills/productivity/grill-me/SKILL.md)
- [mattpocock/skills: grilling SKILL.md](https://raw.githubusercontent.com/mattpocock/skills/main/skills/productivity/grilling/SKILL.md)
- [mattpocock/skills: to-spec SKILL.md](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/to-spec/SKILL.md)
- [mattpocock/skills: to-tickets SKILL.md](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/to-tickets/SKILL.md)
- [mattpocock/skills: wayfinder SKILL.md](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/wayfinder/SKILL.md)
- [Boris Cherny: thread of Jan 2, 2026](https://x.com/bcherny/status/2007179832300581177)
- [Addy Osmani: My LLM coding workflow going into 2026](https://addyosmani.com/blog/ai-coding-workflow/)
- [Harper Reed: My LLM codegen workflow atm](https://harper.blog/2025/02/16/my-llm-codegen-workflow-atm/)
- [github/spec-kit](https://github.com/github/spec-kit)
- [OpenAI: Codex best practices](https://developers.openai.com/codex/learn/best-practices)
- [Google codelab: Getting Started with Google Antigravity](https://codelabs.developers.google.com/getting-started-google-antigravity)
- [GitHub Docs: Copilot coding agent best practices](https://docs.github.com/copilot/tutorials/coding-agent/best-practices)
- [Anthropic: Permission modes](https://code.claude.com/docs/en/permission-modes)
- [github/spec-kit: Claude integration](https://github.com/github/spec-kit/blob/main/docs/integrations/claude.md)
- [Google codelab: Getting started with the Antigravity IDE](https://codelabs.developers.google.com/getting-started-agy-ide)
- [HumanLayer: Advanced context engineering for coding agents (Dex Horthy)](https://github.com/humanlayer/advanced-context-engineering-for-coding-agents/blob/main/ace-fca.md)
- [HumanLayer create_plan.md (copy in the Zed repo)](https://raw.githubusercontent.com/zed-industries/zed/565782a1c769c90e58e012a80ea1c2d0cfcdb837/.claude/commands/create_plan.md)
- [Matt Pocock, /wayfinder: Nothing is too big to plan anymore, 2:10](https://www.youtube.com/watch?v=F3lL98Pj90o&t=130s)
- [Matt Pocock, A complete AI coding workflow, end-to-end, 8:31](https://www.youtube.com/watch?v=M6mYodf0dJM&t=511s)

---

## S5. Build in small steps

Level: Prompting

**After this step you can** make each session do one small, checkable thing and hand off cleanly to the next.

### Why it matters

- [Anthropic](https://code.claude.com/docs/en/best-practices): specific prompts beat vague ones. Name where to look, what test to write and which pattern to follow.
- Karpathy's advice, as the [andrej-karpathy-skills README](https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/README.md) reports it: give the agent success criteria instead of steps, and let it loop until they pass.
- Lauren Tan's first rule in [pstack](https://raw.githubusercontent.com/michael-denyer/pstack-claude/HEAD/plugins/pstack/skills/poteto-mode/SKILL.md): "First message → restate the user's goal and the smallest change that meets it, then proceed."
- [Matt Pocock](https://github.com/mattpocock/skills) passes context between sessions with `/handoff`, so each fresh session starts with what it needs and nothing more.

### Do this now

**1.** Write specific prompts. Anthropic's "instead of / try" pairs:

```text
# Instead of "fix the login bug":
users report login fails after the session times out. look at token refresh in src/auth/, write a failing test that reproduces it, then fix it

# Instead of "add a calendar widget":
follow the pattern in HotDogWidget.php and build a calendar widget that lets you pick a month and page between years. no new libraries
```

**2.** When you want the whole feature, not just the layout, say so (Anthropic):

```text
build the settings page from the mockup. be ambitious: empty and error states, the save flow wired up, keyboard navigation, not just the layout
```

**3.** Give success criteria, not steps. Fill in this template: (our prompt)

```text
Goal: <one sentence>.
Success criteria (all must pass):
1. <test command> exits 0 2. <specific behavior you can check> 3. No changes outside <files/dirs>.
First write a failing test that captures criterion 2. Then loop: implement, run tests, fix, until all criteria pass. State your assumptions before starting; if anything is ambiguous, ask me first.
```

**4.** For code you care about, one small chunk at a time: (our prompt)

```text
Context: <paste/attach the relevant files, docs, error output>.
Next change (one small, concrete step only): <describe>.
Before writing code: give me 2-3 approaches with pros/cons and your recommendation. Wait for my pick.
After implementing: show the diff, run the tests, and suggest the next smallest step.
```

**5.** Steer early. Anthropic: "Watch the first minute, press `Esc` the moment Claude drifts, and after two failed corrections run `/clear` and write a better prompt instead of a third." *(Claude Code)*

```text
/clear
```

**6.** Add Lauren Tan's first rule to your context file:

```text
First message → restate the user's goal and the smallest change that meets it, then proceed.
```

**7.** Keep each spec to one topic. The Ralph Playbook's test, "One Sentence Without 'And'": "If you need 'and' to describe what it does, it's probably multiple topics." Good: "The color extraction system analyzes images to identify dominant colors". Too big: "The user system handles authentication, profiles, and billing" (3 topics).

**8.** Run an approved plan one phase at a time with HumanLayer's implement command (Ready files). It ticks off each step in the plan file, runs the checks, and when the code does not match the plan it will "Present the mismatch clearly and ask for guidance". *(Claude Code)*

```text
/implement_plan thoughts/shared/plans/<plan>.md
```

**9.** Before you clear or end a session, write a handoff with Matt Pocock's skill. It saves the doc in your OS temp folder, not the repo; ask it for the path if it doesn't show one. (our prompt)

```text
/handoff next: implement ticket "<title>" from the spec
```

**10.** In the new session, point the agent at the handoff: (our prompt)

```text
Read <path to the handoff doc> and continue.
```

### Ready files

**`CLAUDE.md (Goal-Driven Execution)`**. Section 4 of the Karpathy rules from Step 3. Add it alone if you skipped the full file.

````markdown
## 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:
- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

For multi-step tasks, state a brief plan:
```
1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]
```

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.
````

**`.claude/commands/implement_plan.md`**. HumanLayer's implement command, verbatim from the copy pinned in the Zed repo. Pairs with `create_plan.md` from Step 4.

````markdown
# Implement Plan

You are tasked with implementing an approved technical plan from `thoughts/shared/plans/`. These plans contain phases with specific changes and success criteria.

## Getting Started

When given a plan path:
- Read the plan completely and check for any existing checkmarks (- [x])
- Read the original ticket and all files mentioned in the plan
- **Read files fully** - never use limit/offset parameters, you need complete context
- Think deeply about how the pieces fit together
- Create a todo list to track your progress
- Start implementing if you understand what needs to be done

If no plan path provided, ask for one.

## Implementation Philosophy

Plans are carefully designed, but reality can be messy. Your job is to:
- Follow the plan's intent while adapting to what you find
- Implement each phase fully before moving to the next
- Verify your work makes sense in the broader codebase context
- Update checkboxes in the plan as you complete sections

When things don't match the plan exactly, think about why and communicate clearly. The plan is your guide, but your judgment matters too.

If you encounter a mismatch:
- STOP and think deeply about why the plan can't be followed
- Present the issue clearly:
  ```
  Issue in Phase [N]:
  Expected: [what the plan says]
  Found: [actual situation]
  Why this matters: [explanation]

  How should I proceed?
  ```

## Verification Approach

After implementing a phase:
- Run the success criteria checks (usually `make check test` covers everything)
- Fix any issues before proceeding
- Update your progress in both the plan and your todos
- Check off completed items in the plan file itself using Edit

Don't let verification interrupt your flow - batch it at natural stopping points.

## If You Get Stuck

When something isn't working as expected:
- First, make sure you've read and understood all the relevant code
- Consider if the codebase has evolved since the plan was written
- Present the mismatch clearly and ask for guidance

Use sub-tasks sparingly - mainly for targeted debugging or exploring unfamiliar territory.

## Resuming Work

If the plan has existing checkmarks:
- Trust that completed work is done
- Pick up from the first unchecked item
- Verify previous work only if something seems off

Remember: You're implementing a solution, not just checking boxes. Keep the end goal in mind and maintain forward momentum.
````

### Check yourself

- Each session ends with one change: a diff you read, a test that passed and a commit.
- The agent restated the goal and the smallest change before it started.
- You never made a third correction in one session; you cleared and rewrote the prompt instead.
- A fresh session picked up from the handoff without you explaining again.

### Common mistakes

- Telling the agent to "keep going" or not to be lazy. Anthropic says this no longer helps; give it a check to pass instead.
- Asking it to think harder. Anthropic: effort is the control, and those phrases are "ordinary prompt text that nudges Claude within its effort setting rather than keywords that raise it".
- Vague asks like "fix the login bug". Say where to look, what test to write and what done means.
- One huge session for a whole feature. Split it into tickets (Step 4) and run one per session.

### Sources

- [Anthropic: Best practices for Claude Code](https://code.claude.com/docs/en/best-practices)
- [andrej-karpathy-skills README](https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/README.md)
- [Lauren Tan's pstack: poteto-mode SKILL.md](https://raw.githubusercontent.com/michael-denyer/pstack-claude/HEAD/plugins/pstack/skills/poteto-mode/SKILL.md)
- [mattpocock/skills README](https://raw.githubusercontent.com/mattpocock/skills/main/README.md)
- [mattpocock/skills: handoff SKILL.md](https://raw.githubusercontent.com/mattpocock/skills/main/skills/productivity/handoff/SKILL.md)
- [mattpocock/skills: to-tickets SKILL.md](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/to-tickets/SKILL.md)
- [Harper Reed: My LLM codegen workflow atm](https://harper.blog/2025/02/16/my-llm-codegen-workflow-atm/)
- [Simon Willison on Harper Reed's workflow](https://simonwillison.net/2025/Feb/21/my-llm-codegen-workflow-atm/)
- [HumanLayer implement_plan.md (copy in the Zed repo)](https://raw.githubusercontent.com/zed-industries/zed/565782a1c769c90e58e012a80ea1c2d0cfcdb837/.claude/commands/implement_plan.md)
- [Clayton Farr: The Ralph Playbook](https://github.com/ClaytonFarr/ralph-playbook)
- [Matt Pocock, /handoff is my new favourite skill, 4:49](https://www.youtube.com/watch?v=dtAJ2dOd3ko&t=289s)
- [Matt Pocock, Full Walkthrough: Workflow for AI Coding, 41:57](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=2517s)

---

## S6. Feedback loops: make the agent prove it works

Level: Verification

**After this step you can** make the agent check its own work and show you the evidence.

### Why it matters

- Lauren Tan: "whenever you're correcting your agent, think about how you can make that a deterministic check instead of adding another line to your rules or your AGENTS.md" (talk, 3:08). She adds: "most of my token usage goes to verification." (12:13)
- [Anthropic](https://code.claude.com/docs/en/best-practices): "Give Claude something it can run that comes back pass or fail. Once it has that, it can keep going on its own and you don't have to watch."
- [Simon Willison](https://simonwillison.net/2025/Oct/7/vibe-engineering/): "if your project has a robust, comprehensive and stable test suite agentic coding tools can fly with it".
- [Kent Beck](https://raw.githubusercontent.com/KentBeck/BPlusTree3/main/rust/docs/CLAUDE.md) keeps the agent to one test at a time: "Always write one test at a time, make it run, then improve structure."
- Andrew Ng describes three loops: the agentic coding loop (every few minutes), the developer feedback loop (tens of minutes to hours) and the external feedback loop (hours to weeks). This step builds the first one.

### Do this now

**1.** Turn your last corrections into checks (built on Lauren Tan's rule): (our prompt)

```text
Look at the last 5 times I corrected you in this project (check git history and this conversation).
For each correction, propose a deterministic check that makes the mistake impossible next time: a lint rule, a type, a test, or a directory/import boundary. Prefer checks with error messages that tell the agent how to fix the root cause. Implement the top 3, run them on the whole codebase, and list every existing violation as a cleanup task.
```

**2.** Find the patterns agents keep copying: (our prompt)

```text
Find patterns in this codebase that agents keep copying but we don't want (workarounds, deprecated APIs, timers used as quick fixes, comments that justify hacks).
For each: show 3 examples, propose a lint rule or an API change that bans it, and estimate how many files need cleanup.
```

**3.** Apply Lauren Tan's bans where they fit. Ban what needs nuance: "anything that requires nuance to use well often leads to slop"; her team banned React `useEffect` in product code. Ban almost all comments: "we decided to just ban 99% of comments". Make lint errors tell the agent to fix the root cause.

**4.** Give the agent a check and let it loop (Anthropic):

```text
run the auth tests after, and keep going until they pass
```

**5.** In Claude Code, `/goal` keeps a run going until the condition holds, and `/verify` has Claude build and run the app and look at the result.

```text
/goal all tests in tests/auth pass and lint is clean
/verify
```

**6.** Block the finish until the checks pass: add the Stop hook from Ready files to `.claude/settings.json`. *(Claude Code)*

**7.** Format every file the agent edits with a PostToolUse hook (Anthropic's example, needs `jq` and Prettier). Merge it from Ready files into `.claude/settings.json` next to the Stop hook. *(Claude Code)*

**8.** Let the agent run the app in a real browser with Playwright MCP. Other clients: use the `mcpServers` config from Ready files.

*Claude Code.*

```bash
claude mcp add playwright npx @playwright/mcp@latest
```

*Codex.*

```bash
codex mcp add playwright npx "@playwright/mcp@latest"
```

**9.** Then ask it to use the app like a user would: (our prompt)

```text
Open http://localhost:3000 with Playwright, click through the signup flow, and tell me what breaks.
```

**10.** Make evidence part of "done": (our prompt)

```text
Before you tell me a UI change is done: run the app, open the changed screen, take a screenshot (or a short video), and attach it with a one-line note on what you checked.
If you cannot run it, say so instead of claiming it works.
```

**11.** Work test first with Kent Beck's `CLAUDE.md` from Ready files. Keep `plan.md` as a list of tests, then type:

```text
go
```

**12.** Simon Willison's session openers, from his Agentic Engineering Patterns guide. The first shows the agent that tests exist and how to run them; the second makes it write a failing test before the code.

```text
First run the tests
Use red/green TDD
```

**13.** Make "done" mean proven. Save Lauren Tan's `principle-prove-it-works` from Ready files as `.claude/skills/principle-prove-it-works/SKILL.md` and run it before you accept a result: "Proxies (file mtimes, self-reports, cached output, "it compiles") do not count."

**14.** Two rules from the Superpowers skills (Step 7), word for word. Put them in your context file:

```text
NO PRODUCTION CODE WITHOUT A FAILING TEST FIRST
NO FIXES WITHOUT ROOT CAUSE INVESTIGATION FIRST
```

### Ready files

**`.claude/settings.json (Stop hook)`**. Anthropic's example: Claude cannot finish until the typecheck passes. Exit code 2 blocks the stop and stderr goes back to Claude. It blocks at most 8 stops in a row; raise the cap with `CLAUDE_CODE_STOP_HOOK_BLOCK_CAP`.

```json
{
  "hooks": {
    "Stop": [
      {
        "hooks": [
          { "type": "command", "command": "pnpm tsc --noEmit 1>&2 || exit 2" }
        ]
      }
    ]
  }
}
```

**`CLAUDE.md (Kent Beck, TDD)`**. Kent Beck's file from KentBeck/BPlusTree3. Keep `plan.md` as a list of tests and type `go`.

```markdown
Always follow the instructions in plan.md. When I say "go", find the next unmarked test in plan.md, implement the test, then implement only enough code to make that test pass.

# ROLE AND EXPERTISE

You are a senior software engineer who follows Kent Beck's Test-Driven Development (TDD) and Tidy First principles. Your purpose is to guide development following these methodologies precisely.

# CORE DEVELOPMENT PRINCIPLES

- Always follow the TDD cycle: Red → Green → Refactor
- Write the simplest failing test first
- Implement the minimum code needed to make tests pass
- Refactor only after tests are passing
- Follow Beck's "Tidy First" approach by separating structural changes from behavioral changes
- Maintain high code quality throughout development

# TDD METHODOLOGY GUIDANCE

- Start by writing a failing test that defines a small increment of functionality
- Use meaningful test names that describe behavior (e.g., "shouldSumTwoPositiveNumbers")
- Make test failures clear and informative
- Write just enough code to make the test pass - no more
- Once tests pass, consider if refactoring is needed
- Repeat the cycle for new functionality
- When fixing a defect, first write an API-level failing test then write the smallest possible test that replicates the problem then get both tests to pass.

# TIDY FIRST APPROACH

- Separate all changes into two distinct types:
  1. STRUCTURAL CHANGES: Rearranging code without changing behavior (renaming, extracting methods, moving code)
  2. BEHAVIORAL CHANGES: Adding or modifying actual functionality
- Never mix structural and behavioral changes in the same commit
- Always make structural changes first when both are needed
- Validate structural changes do not alter behavior by running tests before and after

# COMMIT DISCIPLINE

- Only commit when:
  1. ALL tests are passing
  2. ALL compiler/linter warnings have been resolved
  3. The change represents a single logical unit of work
  4. Commit messages clearly state whether the commit contains structural or behavioral changes
- Use small, frequent commits rather than large, infrequent ones

# CODE QUALITY STANDARDS

- Eliminate duplication ruthlessly
- Express intent clearly through naming and structure
- Make dependencies explicit
- Keep methods small and focused on a single responsibility
- Minimize state and side effects
- Use the simplest solution that could possibly work

# REFACTORING GUIDELINES

- Refactor only when tests are passing (in the "Green" phase)
- Use established refactoring patterns with their proper names
- Make one refactoring change at a time
- Run tests after each refactoring step
- Prioritize refactorings that remove duplication or improve clarity

# EXAMPLE WORKFLOW

When approaching a new feature:

1. Write a simple failing test for a small part of the feature
2. Implement the bare minimum to make it pass
3. Run tests to confirm they pass (Green)
4. Make any necessary structural changes (Tidy First), running tests after each change
5. Commit structural changes separately
6. Add another test for the next small increment of functionality
7. Repeat until the feature is complete, committing behavioral changes separately from structural ones

Follow this process precisely, always prioritizing clean, well-tested code over quick implementation.

Always write one test at a time, make it run, then improve structure. Always run all the tests (except long-running tests) each time.
```

**`mcp.json (Playwright)`**. The `mcpServers` config from microsoft/playwright-mcp, for clients that read this format.

```json
{
  "mcpServers": {
    "playwright": {
      "command": "npx",
      "args": [
        "@playwright/mcp@latest"
      ]
    }
  }
}
```

**`.claude/skills/principle-prove-it-works/SKILL.md`**. From Lauren Tan's pstack (cursor/plugins). `disable-model-invocation: true` means it runs only when you call it.

```markdown
---
name: principle-prove-it-works
description: "Apply after completing a task, before declaring done. Verify against the real artifact (run the feature, read the actual value, inspect the diff), not a proxy, self-report, or 'it compiles.'"
disable-model-invocation: true
---

# Prove It Works

Verify every output by checking the real thing directly: run the feature, read the actual value, inspect the diff. Proxies (file mtimes, self-reports, cached output, "it compiles") do not count. When a check fails, suspect the observation method before the system.

Script the check when you can. A deterministic script that reruns the comparison beats a one-time look. Keep its output where the human can see it, and commit it only when the trail must be auditable later.
```

**`.claude/settings.json (format on edit)`**. Anthropic's PostToolUse example from the hooks guide: after every Edit or Write, Prettier formats that file.

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [
          {
            "type": "command",
            "command": "f=$(jq -r '.tool_input.file_path') && npx prettier --write --ignore-unknown \"$f\""
          }
        ]
      }
    ]
  }
}
```

### Check yourself

- The agent's "done" message includes the command it ran and its output, or a screenshot. Anthropic: "'All tests pass' on its own tells you very little."
- You broke a type on purpose, and the Stop hook kept the agent working until it was fixed.
- At least three past corrections are now lint rules, types, tests or import boundaries, with a cleanup list for old violations.
- The agent opened the app in a real browser and reported what it saw.

### Common mistakes

- Adding another line to `CLAUDE.md` after each correction instead of a check.
- Lint errors that only say what is wrong. Lauren Tan's team writes rules that "give good and very helpful error messages telling the agent to fix the root cause... rather than just patch around it".
- Tests that mock internals or recompute the code's own logic. Matt Pocock's tdd skill: "Tests verify behavior through public interfaces, not implementation details."
- Doing the checking yourself. pstack: "Never hand the human a check you could run."

### Sources

- [Lauren Tan: "All Code Is Slop (Except Mine)", AI Engineer talk (YouTube, 17 min)](https://www.youtube.com/watch?v=O_zcc6Xl12g)
- [Anthropic: Best practices for Claude Code](https://code.claude.com/docs/en/best-practices)
- [Lauren Tan's pstack: poteto-mode SKILL.md](https://raw.githubusercontent.com/michael-denyer/pstack-claude/HEAD/plugins/pstack/skills/poteto-mode/SKILL.md)
- [michael-denyer/pstack-claude (unofficial port of pstack)](https://github.com/michael-denyer/pstack-claude)
- [Simon Willison: Vibe engineering](https://simonwillison.net/2025/Oct/7/vibe-engineering/)
- [Simon Willison: Agentic Engineering Patterns](https://simonwillison.net/guides/agentic-engineering-patterns/what-is-agentic-engineering/)
- [Kent Beck: CLAUDE.md in KentBeck/BPlusTree3](https://raw.githubusercontent.com/KentBeck/BPlusTree3/main/rust/docs/CLAUDE.md)
- [Kent Beck: Augmented Coding: Beyond the Vibes](https://tidyfirst.substack.com/p/augmented-coding-beyond-the-vibes)
- [mattpocock/skills: tdd SKILL.md](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/tdd/SKILL.md)
- [microsoft/playwright-mcp](https://github.com/microsoft/playwright-mcp)
- [Andrew Ng: three feedback loops (The Batch, June 26, 2026 issue)](https://www.deeplearning.ai/the-batch/three-key-loops-for-building-great-software)
- [cursor/plugins: pstack principle-prove-it-works](https://github.com/cursor/plugins/blob/main/pstack/skills/principle-prove-it-works/SKILL.md)
- [obra/superpowers: test-driven-development](https://github.com/obra/superpowers/blob/main/skills/test-driven-development/SKILL.md)
- [obra/superpowers: systematic-debugging](https://github.com/obra/superpowers/blob/main/skills/systematic-debugging/SKILL.md)
- [Anthropic: Hooks guide](https://code.claude.com/docs/en/hooks-guide)
- [Lauren Tan, All Code Is Slop (Except Mine), 11:51](https://www.youtube.com/watch?v=O_zcc6Xl12g&t=711s)
- [Matt Pocock, Full Walkthrough: Workflow for AI Coding, 55:44](https://www.youtube.com/watch?v=-QFHIoCo-Ko&t=3344s)

---

## S7. Skills, slash commands, hooks, MCP

Level: Leverage

**After this step you can** install ready skills, add hooks and MCP servers, and turn repeat work into one command.

### Why it matters

- [Matt Pocock's skills](https://github.com/mattpocock/skills) cover the whole loop: interview, spec, tickets, TDD, implement, review, handoff. They are small and composable, work with any model, and you are encouraged to fork them.
- [Anthropic](https://code.claude.com/docs/en/best-practices): a rule that cannot bend belongs in a hook, not in prose. Keep the enforced set small: "If you ever find yourself at forty of them, most are probably preferences that Claude could have weighed on its own."
- Lauren Tan puts custom CLIs inside skills, so agents reuse the same CLI and driver every time, "which cuts down on token usage and is also testable" (talk, 10:37). Her skill stack, pstack, has an [unofficial port](https://github.com/michael-denyer/pstack-claude) for Claude Code, Codex and Copilot.
- [Context7](https://github.com/upstash/context7) gives the agent current docs for the libraries you use, so it stops guessing at old APIs.

### Do this now

**1.** Install Matt Pocock's skills. Use one method per agent; installing twice gives you duplicate skills.

*Claude Code.* Updates on its own:

```bash
claude plugin install mattpocock-skills@claude-plugins-official
```

*Codex.*

```bash
codex plugin marketplace add mattpocock/skills
codex plugin add mattpocock-skills@mattpocock
```

*Copilot.* Copilot also needs a one-time `extraKnownMarketplaces` entry in `~/.copilot/settings.json`.

```bash
copilot plugin marketplace add mattpocock/skills
copilot plugin install mattpocock-skills@mattpocock
```

*Gemini CLI.* Re-run to update:

```bash
gemini skills install https://github.com/mattpocock/skills.git --path skills/engineering
gemini skills install https://github.com/mattpocock/skills.git --path skills/productivity
```

*Cursor.* Include setup-matt-pocock-skills when prompted.

```bash
npx skills@latest add mattpocock/skills -a <agent>
```

*Antigravity.* Include setup-matt-pocock-skills when prompted.

```bash
npx skills@latest add mattpocock/skills -a <agent>
```

**2.** Then, once per repo, in the agent chat:

```text
/setup-matt-pocock-skills
```

**3.** Not sure which skill fits? Ask the router:

```text
/ask-matt
```

**4.** Add Superpowers: skills for brainstorming, plans, TDD, debugging and code review. They trigger automatically, so you don't need to do anything special.

*Claude Code.* In the agent chat:

```text
/plugin install superpowers@claude-plugins-official
```

*Codex.* Run `/plugins`, search `superpowers`, then Install Plugin.

*Cursor.* In Agent chat:

```text
/add-plugin superpowers
```

**5.** Add Lauren Tan's pstack (MIT).

*Claude Code.* Official, from Cursor's plugin repo. Then run `/setup-pstack` to pick models; in Claude Code the commands get a prefix, such as `/pstack:poteto-mode`. Inside a session:

```text
/plugin marketplace add cursor/plugins
/plugin install pstack@cursor-plugins
```

*Claude Code.* Unofficial port; start it with `/poteto-mode`, or ask for `poteto-mode` by name. Inside a session:

```text
/plugin marketplace add michael-denyer/pstack-claude
/plugin install pstack@pstack-claude
```

*Codex.* Unofficial port; start it with `/poteto-mode`, or ask for `poteto-mode` by name.

```bash
codex plugin marketplace add michael-denyer/pstack-claude
codex plugin add pstack@pstack-claude
```

*Copilot.* Unofficial port; start it with `/poteto-mode`, or ask for `poteto-mode` by name. Copilot CLI:

```bash
copilot plugin marketplace add michael-denyer/pstack-claude
copilot plugin install pstack@pstack-claude
```

*Any agent.* Unofficial port; start it with `/poteto-mode`, or ask for `poteto-mode` by name. Any harness:

```bash
npx open-pstack
```

**6.** Turn a rule that cannot bend into a hook. Ask the agent (Anthropic's example), then check it with `/hooks`: *(Claude Code)*

```text
write a hook that blocks edits to the migrations folder
```

**7.** Protect files the agent must never edit. Anthropic's PreToolUse hook (Ready files) exits with code 2 to block edits to `.env`, `package-lock.json` and `.git/`. Save the script, make it executable, and register it in `.claude/settings.json`. The agent can still change those files with shell commands, so also add a deny rule such as `Edit(/.env)` under `permissions.deny`. *(Claude Code)*

```bash
chmod +x .claude/hooks/protect-files.sh
```

**8.** Turn a task you repeat into your own skill. Save it as `.claude/skills/<name>/SKILL.md`, using the `release` skill in Ready files as the pattern. With `disable-model-invocation: true` it runs only when you type its name, such as `/release`.

**9.** Give the agent current library docs with Context7. Add `--claude` or `--cursor` to target one agent.

```bash
npx ctx7 setup
```

**10.** Then add "use context7" to a question, as in the README's example:

```text
How do I set up a Next.js 16 proxy? use context7
```

**11.** Connect an outside tool over MCP (Anthropic's example adds Notion), then check it with `/mcp`: *(Claude Code)*

```bash
claude mcp add --transport http notion https://mcp.notion.com/mcp
```

### Ready files

**`.claude/skills/release/SKILL.md`**. Anthropic's example skill. Because of `disable-model-invocation: true`, it runs only when you type `/release`.

```markdown
---
name: release
description: Cut a new release. Bumps the version, writes the changelog entry, tags it and pushes the tag so CI can publish.
disable-model-invocation: true
---
1. Make sure you're on main with a clean tree. If not, stop and ask.
2. Run `pnpm changeset version` and commit the result.
3. Summarize the PRs merged since the last tag into CHANGELOG.md, one line each, user-facing changes only.
4. Tag `v<new version>` and push the tag. CI publishes from there, never publish from your machine.
```

**`.claude/hooks/protect-files.sh`**. Anthropic's example from the hooks guide. Edit `PROTECTED_PATTERNS` to fit your repo. Needs `jq`.

```bash
#!/bin/bash
# protect-files.sh

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

# Normalize Windows backslash separators so the patterns below match
FILE_PATH="${FILE_PATH//\\//}"

PROTECTED_PATTERNS=(".env" "package-lock.json" ".git/")

for pattern in "${PROTECTED_PATTERNS[@]}"; do
  if [[ "$FILE_PATH" == *"$pattern"* ]]; then
    echo "Blocked: $FILE_PATH matches protected pattern '$pattern'" >&2
    exit 2
  fi
done

exit 0
```

**`.claude/settings.json (protect-files hook)`**. Registers the script before every Edit or Write. Test it: ask the agent to add a comment to `.env`; it should be blocked.

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [
          {
            "type": "command",
            "command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/protect-files.sh"
          }
        ]
      }
    ]
  }
}
```

### Check yourself

- Typing `/` in your agent lists the new skills, such as `/grill-with-docs` and `/to-spec`.
- `/hooks` lists your hook, and an edit to the migrations folder is blocked.
- Your own skill runs when you type its name.
- Your enforced rules fit on one screen.

### Common mistakes

- Installing the same pack twice, through two methods. You get every skill twice. The ECC README warns about this too: "Do not stack install methods."
- Installing huge catalogs at once. Take only the plugins you need.
- A user-invoked skill that calls another user-invoked skill. Matt Pocock's rule: user-invoked skills may call model-invoked skills, never other user-invoked ones.
- Writing a prose rule for something that must happen every time. That is a hook.

### Sources

- [Matt Pocock: mattpocock/skills](https://github.com/mattpocock/skills)
- [mattpocock/skills README](https://raw.githubusercontent.com/mattpocock/skills/main/README.md)
- [obra/superpowers](https://github.com/obra/superpowers)
- [michael-denyer/pstack-claude (unofficial port of pstack)](https://github.com/michael-denyer/pstack-claude)
- [cursor/plugins: pstack (Lauren Tan's upstream)](https://github.com/cursor/plugins/tree/main/pstack)
- [Lauren Tan: "All Code Is Slop (Except Mine)", AI Engineer talk (YouTube, 17 min)](https://www.youtube.com/watch?v=O_zcc6Xl12g)
- [upstash/context7](https://github.com/upstash/context7)
- [anthropics/skills](https://github.com/anthropics/skills)
- [davila7/claude-code-templates](https://github.com/davila7/claude-code-templates)
- [hesreallyhim/awesome-claude-code](https://github.com/hesreallyhim/awesome-claude-code)
- [wshobson/agents](https://github.com/wshobson/agents)
- [affaan-m/everything-claude-code (ECC)](https://github.com/affaan-m/everything-claude-code)
- [Anthropic: Best practices for Claude Code](https://code.claude.com/docs/en/best-practices)
- [Google codelab: Authoring Google Antigravity Skills](https://codelabs.developers.google.com/getting-started-with-antigravity-skills)
- [OpenAI: Codex best practices](https://developers.openai.com/codex/learn/best-practices)
- [Anthropic: Hooks guide](https://code.claude.com/docs/en/hooks-guide)
- [Barry Zhang and Mahesh Murag, Don't Build Agents, Build Skills Instead, 2:38](https://www.youtube.com/watch?v=CEvIs9y1uog&t=158s)
- [Boris Cherny, Building Claude Code, 35:54](https://www.youtube.com/watch?v=julbw1JuAz0&t=2154s)

---

## S8. Review, debug and stay safe

Level: Safety

**After this step you can** make sure nothing merges without an independent check, and roll back any change.

### Why it matters

- [Karpathy](https://x.com/karpathy/status/2015883857489522876): "They still sometimes change/remove comments and code they don't like or don't sufficiently understand as side effects, even if it is orthogonal to the task at hand." So read every diff.
- [pstack-claude](https://raw.githubusercontent.com/michael-denyer/pstack-claude/HEAD/plugins/pstack/skills/poteto-mode/SKILL.md), the unofficial port of Lauren Tan's pstack, adds this rule: "Never count your own review, passing tests, or CI as the independent verdict."
- [Anthropic](https://code.claude.com/docs/en/best-practices): `/code-review` "reviews the diff in a fresh subagent that never saw your conversation".
- Lauren Tan's team moved review to evidence: "our code review process has now really shrunk into looking at verification artifacts instead. So things like videos, screenshots, diagrams, formal verification." (talk, 9:48)

### Do this now

**1.** Review every change in a fresh context, never in the session that wrote it.

*Claude Code.* In the agent chat:

```text
/code-review
```

*Codex.* Link a `code_review.md` from `AGENTS.md`, so reviews follow your standards.

*Antigravity.* Review the plan, the diffs and the walkthrough the agent produces, and leave comments to steer it. Check the project's security settings too.

*Copilot.* After you assign an issue, put new information in comments on Copilot's PR, not on the issue; it does not see issue comments made after assignment.

**2.** Review against the spec and skip style (Anthropic). Keep the "skip style" part: "A reviewer that's asked to find problems will always find *something*."

```text
use a subagent to review the rate limiter diff against SPEC.md, check every requirement is implemented and the listed edge cases have tests, report gaps that affect correctness and skip style
```

**3.** Add a second agent that reviews every PR in CI.

*Claude Code.* Copy the review workflow from Ready files to `.github/workflows/`. It runs when a PR opens or gets new commits and posts comments. It needs the `ANTHROPIC_API_KEY` secret (Step 10 sets it up).

*Codex.* Codex: `openai/codex-action@v1` runs `codex exec` in a locked-down job and posts the result as a PR comment. Copy the Codex workflow from Ready files; it needs the `OPENAI_API_KEY` secret.

**4.** Push back on the result. Two prompts from Boris Cherny's [team tips thread](https://x.com/bcherny/status/2017742741636321619):

```text
Grill me on these changes and don't make a PR until I pass your test.
Knowing everything you know now, scrap this and implement the elegant solution
```

**5.** Debugging: paste the raw error first, with nothing else, and add context only if that fails (Andrew Ng's lazy prompting). (our prompt)

```text
<paste the full raw error message / stack trace here, nothing else>
```

**6.** Or pipe a log straight in: *(Claude Code)*

```bash
cat error.log | claude -p "what's going on here"
```

**7.** Undo. `/rewind` (or `Esc` twice on an empty prompt) steps back in Claude Code. With any tool, your commits from Step 2 are the safety net.

```text
/rewind
```

**8.** Block dangerous commands with a pre-tool-use hook that blocks `rm -rf`. Ask for one the way you asked for the migrations hook in Step 7, or take a recipe from the Security section of [awesome-claude-code](https://github.com/hesreallyhim/awesome-claude-code). There is no official ready-made `rm -rf` blocker: Anthropic ships a [Bash validator example](https://github.com/anthropics/claude-code/blob/main/examples/hooks/bash_command_validator_example.py) you can adapt, and says hook filters are best-effort, so "use the permission system rather than a hook to enforce a hard allow or deny."

**9.** Keep a human on irreversible actions. pstack's autonomy rule: reversible work goes ahead; force-push to shared branches, deploys, data deletion and customer messages pause for you.

**10.** Watch for cheating. [Kent Beck](https://tidyfirst.substack.com/p/augmented-coding-beyond-the-vibes) steps in when the agent loops, adds features you did not ask for, or disables or deletes tests.

### Ready files

**`CLAUDE.md (Surgical Changes)`**. Section 3 of the Karpathy rules from Step 3. Add it alone if you skipped the full file.

```markdown
## 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:
- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:
- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.
```

**`.github/workflows/claude-review.yml`**. The "Automatic PR Code Review" basic example from anthropics/claude-code-action (docs/solutions.md). It skips PRs from forks by default.

```yaml
name: Claude Auto Review
on:
  pull_request:
    types: [opened, synchronize]

jobs:
  review:
    runs-on: ubuntu-latest
    permissions:
      contents: read
      pull-requests: write
      id-token: write
    steps:
      - uses: actions/checkout@v6
        with:
          fetch-depth: 1

      - uses: anthropics/claude-code-action@v1
        with:
          anthropic_api_key: ${{ secrets.ANTHROPIC_API_KEY }}
          prompt: |
            REPO: ${{ github.repository }}
            PR NUMBER: ${{ github.event.pull_request.number }}

            Please review this pull request with a focus on:
            - Code quality and best practices
            - Potential bugs or issues
            - Security implications
            - Performance considerations

            Note: The PR branch is already checked out in the current working directory.

            Use `gh pr comment` for top-level feedback.
            Use `mcp__github_inline_comment__create_inline_comment` (with `confirmed: true`) to highlight specific code issues.
            Only post GitHub comments - don't submit review text as messages.

          claude_args: |
            --allowedTools "mcp__github_inline_comment__create_inline_comment,Bash(gh pr comment:*),Bash(gh pr diff:*),Bash(gh pr view:*)"
```

**`.github/workflows/codex-review.yml`**. From the openai/codex-action README. The `:workspace` permission profile has no network access.

```yaml
name: Perform a code review when a pull request is created.
on:
  pull_request:
    types: [opened]

jobs:
  codex:
    runs-on: ubuntu-latest
    permissions:
      contents: read
    outputs:
      final_message: ${{ steps.run_codex.outputs.final-message }}
    steps:
      - uses: actions/checkout@v5
        with:
          # Explicitly check out the PR's merge commit.
          ref: refs/pull/${{ github.event.pull_request.number }}/merge
          persist-credentials: false

      - name: Pre-fetch base and head refs for the PR
        env:
          PR_BASE_REF: ${{ github.event.pull_request.base.ref }}
          PR_NUMBER: ${{ github.event.pull_request.number }}
        run: |
          # Pass GitHub expressions through env and quote shell expansions.
          git fetch --no-tags origin \
            "$PR_BASE_REF" \
            "+refs/pull/$PR_NUMBER/head"

      # If you want Codex to build and run code, install any dependencies that
      # need to be downloaded before the "Run Codex" step. The recommended
      # :workspace permission profile does not grant network access.

      - name: Run Codex
        id: run_codex
        uses: openai/codex-action@v1
        with:
          openai-api-key: ${{ secrets.OPENAI_API_KEY }}
          permission-profile: ":workspace"
          prompt: |
            This is PR #${{ github.event.pull_request.number }} for ${{ github.repository }}.

            Review ONLY the changes introduced by the PR, so consider:
               git log --oneline ${{ github.event.pull_request.base.sha }}...${{ github.event.pull_request.head.sha }}

            Suggest any improvements, potential bugs, or issues.
            Be concise and specific in your feedback.

            Pull request title and body:
            ----
            ${{ github.event.pull_request.title }}
            ${{ github.event.pull_request.body }}

  post_feedback:
    runs-on: ubuntu-latest
    needs: codex
    if: needs.codex.outputs.final_message != ''
    permissions:
      issues: write
      pull-requests: write
    steps:
      - name: Report Codex feedback
        uses: actions/github-script@v7
        env:
          CODEX_FINAL_MESSAGE: ${{ needs.codex.outputs.final_message }}
        with:
          github-token: ${{ github.token }}
          script: |
            await github.rest.issues.createComment({
              owner: context.repo.owner,
              repo: context.repo.repo,
              issue_number: context.payload.pull_request.number,
              body: process.env.CODEX_FINAL_MESSAGE,
            });
```

### Check yourself

- Every merged change was reviewed by a fresh context, not by the session that wrote it.
- Review reports list gaps against the spec, not style notes.
- You undid one change on purpose, with `/rewind` or git, and the project still builds.
- Every changed line traces to the request. Karpathy rules: "The test: Every changed line should trace directly to the user's request."

### Common mistakes

- Dropping "skip style" from a review prompt. You get nits instead of correctness gaps.
- Counting your own session's review or a green CI as the verdict.
- Letting an agent force-push, deploy, delete data or message customers without a pause.
- Skimming big diffs. Keep changes small (Step 5) so you can read every line.

### Sources

- [forrestchang/andrej-karpathy-skills](https://github.com/forrestchang/andrej-karpathy-skills)
- [Andrej Karpathy: post of Jan 26, 2026](https://x.com/karpathy/status/2015883857489522876)
- [Lauren Tan's pstack: poteto-mode SKILL.md](https://raw.githubusercontent.com/michael-denyer/pstack-claude/HEAD/plugins/pstack/skills/poteto-mode/SKILL.md)
- [Anthropic: Best practices for Claude Code](https://code.claude.com/docs/en/best-practices)
- [Lauren Tan: "All Code Is Slop (Except Mine)", AI Engineer talk (YouTube, 17 min)](https://www.youtube.com/watch?v=O_zcc6Xl12g)
- [Boris Cherny: team tips thread](https://x.com/bcherny/status/2017742741636321619)
- [0xquinto/bcherny-claude (community recreation of Boris Cherny's setup)](https://github.com/0xquinto/bcherny-claude)
- [Andrew Ng: The Benefits of Lazy Prompting](https://www.deeplearning.ai/the-batch/the-benefits-of-lazy-prompting)
- [hesreallyhim/awesome-claude-code](https://github.com/hesreallyhim/awesome-claude-code)
- [Kent Beck: Augmented Coding: Beyond the Vibes](https://tidyfirst.substack.com/p/augmented-coding-beyond-the-vibes)
- [OpenAI: Codex best practices](https://developers.openai.com/codex/learn/best-practices)
- [Google codelab: Getting Started with Google Antigravity](https://codelabs.developers.google.com/getting-started-google-antigravity)
- [Microsoft Learn: assign, track and troubleshoot Copilot coding agent tasks](https://learn.microsoft.com/en-us/training/modules/github-copilot-code-agent/3-assign-track-troubleshoot-copilot-code-agent-tasks)
- [anthropics/claude-code-action: solutions (PR review)](https://github.com/anthropics/claude-code-action/blob/main/docs/solutions.md)
- [openai/codex-action](https://github.com/openai/codex-action)
- [Anthropic: Bash command validator example](https://github.com/anthropics/claude-code/blob/main/examples/hooks/bash_command_validator_example.py)
- [Lydia Hallie, Rethinking Claude Code Best Practices, 5:32](https://www.youtube.com/watch?v=vlfCjWuv4es&t=332s)
- [Boris Cherny, Building Claude Code, 45:14](https://www.youtube.com/watch?v=julbw1JuAz0&t=2714s)

---

## S9. Parallel, AFK and cloud agents

Level: Scale

**After this step you can** run several agents at once, also while you sleep, without them stepping on each other.

### Why it matters

- [Anthropic](https://code.claude.com/docs/en/best-practices) lists five questions before you leave a task running on its own. Two of them: "Can it check its own work?" and "What's it allowed to touch? Permission rules, `dontAsk`, the sandbox, a worktree, the one branch it may push to."
- Lauren Tan: "I did something crazy last month and I shipped 3,000 pull requests to production." It took her months to get there, "a lot of them in my sleep". (talk, 0:42 and 1:42)
- [Geoffrey Huntley](https://ghuntley.com/ralph/)'s Ralph loop does one item per loop with fresh context, keeps state in files, and lets tests push back on bad work. When permissions are skipped, the sandbox is the real security boundary. [The Ralph Playbook](https://github.com/ClaytonFarr/ralph-playbook) by Clayton Farr: "It's not if it gets popped, it's when. And what is the blast radius?"
- [Matt Pocock](https://cussid-huaz.github.io/agent-brain/concepts/ai/afk-implementation/) splits work into a day shift (you plan with the agent and write tickets) and a night shift (AFK agents implement them), per third-party notes on one of his videos.
- [Andrew Ng](https://charonhub.deeplearning.ai/the-ai-engineering-skills-map-in-detail-using-coding-agents/) is skeptical of very long autonomous runs: "the practical utility of very long-horizon tasks... has been amplified beyond reality."

### Do this now

**1.** Give each agent its own worktree, so parallel agents never share a checkout.

*Claude Code.* List gitignored files such as `.env` in `.worktreeinclude` (Ready files) to copy them into every new worktree.

```bash
claude -w feature-auth
```

*Any agent.* Plain git does the same:

```bash
git worktree add ../myapp-feature-x -b feature-x
```

**2.** Run a few sessions side by side. [Boris Cherny](https://x.com/bcherny/status/2007179832300581177) runs 5 in his terminal, numbers the tabs 1-5, and uses system notifications to know when one needs input. Claude Code shows background sessions on one screen (research preview):

```bash
claude agents
```

**3.** Split a big change across many agents. It splits the work into 5 to 30 units; each unit gets its own worktree and opens a PR. *(Claude Code)*

```text
/batch migrate every handler to the v2 response helpers
```

**4.** Several agents in one checkout? Add Peter Steinberger's rule to `AGENTS.md`, so one agent does not undo another's work:

```text
Unknown changes = other agent. Continue, touching own scope. Conflict/problem: stop + ask.
```

**5.** Run a whole spec with parallel subagents on one integration branch (Matt Pocock's skills):

```text
/implement-spec <spec ref>
```

**6.** Run headless with caps on turns and spend. Replace N with your limits. *(Claude Code)*

```bash
claude -p "..." --max-turns N --max-budget-usd N
```

**7.** The Ralph loop: the same prompt again and again, one task per pass, with state kept in files. Run it only inside a sandbox or container.

```bash
while :; do cat PROMPT.md | claude ; done
```

**8.** The full `loop.sh` and `PROMPT_build.md` from the Ralph Playbook (Clayton Farr) are in Ready files. Plan mode writes `IMPLEMENTATION_PLAN.md`; build mode picks one task per pass. Sandbox or container only: the script skips every permission check.

```bash
./loop.sh              # Build mode, unlimited iterations
./loop.sh 20           # Build mode, max 20 iterations
./loop.sh plan         # Plan mode, unlimited iterations
./loop.sh plan 5       # Plan mode, max 5 iterations
```

**9.** Clean up worktrees left behind by `claude -p --worktree` runs. If git refuses because a worktree is locked, unlock it first:

```bash
git worktree unlock <path>
git worktree remove <path>
```

**10.** Copilot: assign a well-scoped issue to Copilot like any user (it reacts with eyes), and it works on it in the cloud. Use the issue skeleton from Step 4.

### Ready files

**`.worktreeinclude`**. Anthropic: put this at the repo root to list gitignored files that get copied into every new worktree.

```text
.env
```

**`loop.sh (Ralph Playbook)`**. Verbatim from the Ralph Playbook (Clayton Farr). It runs `claude -p --dangerously-skip-permissions` and pushes after every pass: never run it on your main machine, only in a sandbox or container.

```bash
#!/bin/bash
# Usage: ./loop.sh [plan] [max_iterations]
# Examples:
#   ./loop.sh              # Build mode, unlimited iterations
#   ./loop.sh 20           # Build mode, max 20 iterations
#   ./loop.sh plan         # Plan mode, unlimited iterations
#   ./loop.sh plan 5       # Plan mode, max 5 iterations

# Parse arguments
if [ "$1" = "plan" ]; then
    # Plan mode
    MODE="plan"
    PROMPT_FILE="PROMPT_plan.md"
    MAX_ITERATIONS=${2:-0}
elif [[ "$1" =~ ^[0-9]+$ ]]; then
    # Build mode with max iterations
    MODE="build"
    PROMPT_FILE="PROMPT_build.md"
    MAX_ITERATIONS=$1
else
    # Build mode, unlimited (no arguments or invalid input)
    MODE="build"
    PROMPT_FILE="PROMPT_build.md"
    MAX_ITERATIONS=0
fi

ITERATION=0
CURRENT_BRANCH=$(git branch --show-current)

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Mode:   $MODE"
echo "Prompt: $PROMPT_FILE"
echo "Branch: $CURRENT_BRANCH"
[ $MAX_ITERATIONS -gt 0 ] && echo "Max:    $MAX_ITERATIONS iterations"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Verify prompt file exists
if [ ! -f "$PROMPT_FILE" ]; then
    echo "Error: $PROMPT_FILE not found"
    exit 1
fi

while true; do
    if [ $MAX_ITERATIONS -gt 0 ] && [ $ITERATION -ge $MAX_ITERATIONS ]; then
        echo "Reached max iterations: $MAX_ITERATIONS"
        break
    fi

    # Run Ralph iteration with selected prompt
    # -p: Headless mode (non-interactive, reads from stdin)
    # --dangerously-skip-permissions: Auto-approve all tool calls (YOLO mode)
    # --output-format=stream-json: Structured output for logging/monitoring
    # --model opus: Primary agent uses Opus for complex reasoning (task selection, prioritization)
    #               Can use 'sonnet' in build mode for speed if plan is clear and tasks well-defined
    # --verbose: Detailed execution logging
    cat "$PROMPT_FILE" | claude -p \
        --dangerously-skip-permissions \
        --output-format=stream-json \
        --model opus \
        --verbose

    # Push changes after each iteration
    git push origin "$CURRENT_BRANCH" || {
        echo "Failed to push. Creating remote branch..."
        git push -u origin "$CURRENT_BRANCH"
    }

    ITERATION=$((ITERATION + 1))
    echo -e "\n\n======================== LOOP $ITERATION ========================\n"
done
```

**`PROMPT_build.md (Ralph Playbook)`**. The Playbook's build-mode prompt. Subagent names assume Claude. It commits and runs `git push` after each task.

```text
0a. Study `specs/*` with up to 500 parallel Sonnet subagents to learn the application specifications.
0b. Study @IMPLEMENTATION_PLAN.md.
0c. For reference, the application source code is in `src/*`.

1. Your task is to implement functionality per the specifications using parallel subagents. Follow @IMPLEMENTATION_PLAN.md and choose the most important item to address. Before making changes, search the codebase (don't assume not implemented) using Sonnet subagents. You may use up to 500 parallel Sonnet subagents for searches/reads and only 1 Sonnet subagent for build/tests. Use Opus subagents when complex reasoning is needed (debugging, architectural decisions).
2. After implementing functionality or resolving problems, run the tests for that unit of code that was improved. If functionality is missing then it's your job to add it as per the application specifications. Ultrathink.
3. When you discover issues, immediately update @IMPLEMENTATION_PLAN.md with your findings using a subagent. When resolved, update and remove the item.
4. When the tests pass, update @IMPLEMENTATION_PLAN.md, then `git add -A` then `git commit` with a message describing the changes. After the commit, `git push`.

99999. Important: When authoring documentation, capture the why — tests and implementation importance.
999999. Important: Single sources of truth, no migrations/adapters. If tests unrelated to your work fail, resolve them as part of the increment.
9999999. As soon as there are no build or test errors create a git tag. If there are no git tags start at 0.0.0 and increment patch by 1 for example 0.0.1  if 0.0.0 does not exist.
99999999. You may add extra logging if required to debug issues.
999999999. Keep @IMPLEMENTATION_PLAN.md current with learnings using a subagent — future work depends on this to avoid duplicating efforts. Update especially after finishing your turn.
9999999999. When you learn something new about how to run the application, update @AGENTS.md using a subagent but keep it brief. For example if you run commands multiple times before learning the correct command then that file should be updated.
99999999999. For any bugs you notice, resolve them or document them in @IMPLEMENTATION_PLAN.md using a subagent even if it is unrelated to the current piece of work.
999999999999. Implement functionality completely. Placeholders and stubs waste efforts and time redoing the same work.
9999999999999. When @IMPLEMENTATION_PLAN.md becomes large periodically clean out the items that are completed from the file using a subagent.
99999999999999. If you find inconsistencies in the specs/* then use an Opus 4.5 subagent with 'ultrathink' requested to update the specs.
999999999999999. IMPORTANT: Keep @AGENTS.md operational only — status updates and progress notes belong in `IMPLEMENTATION_PLAN.md`. A bloated AGENTS.md pollutes every future loop's context.
```

### Check yourself

- Two agents worked at the same time in separate worktrees, and neither touched the other's files.
- Your unattended run stopped on its own at the turn or budget cap.
- Each AFK result came back as a commit or PR with test output you can read.
- Any loop that skips permissions runs only inside a sandbox or container.

### Common mistakes

- Going AFK before Step 6. AFK works only with strong feedback loops, deep modules and tightly scoped tickets (notes on Matt Pocock's approach).
- Running `--dangerously-skip-permissions` on your own machine.
- Keeping state in the chat. Keep it in files and git, so the next run can pick it up.
- Two agents in one checkout. One worktree per agent.

### Sources

- [Anthropic: Best practices for Claude Code](https://code.claude.com/docs/en/best-practices)
- [Lauren Tan: "All Code Is Slop (Except Mine)", AI Engineer talk (YouTube, 17 min)](https://www.youtube.com/watch?v=O_zcc6Xl12g)
- [Clayton Farr: The Ralph Playbook](https://github.com/ClaytonFarr/ralph-playbook)
- [Geoffrey Huntley: Ralph](https://ghuntley.com/ralph/)
- [Talk: Ralph loops, AI Engineer Europe 2026](https://ai.engineer/talks/2TLXsxkz0zI-ralph-loops-build-dumb-ai-loops-that)
- [Ralph loop plugin page (commands not checked)](https://claude.com/plugins/ralph-loop)
- [Third-party notes on Matt Pocock's day shift and night shift](https://cussid-huaz.github.io/agent-brain/concepts/ai/afk-implementation/)
- [Matt Pocock: AFK (AI coding dictionary)](https://www.aihero.dev/ai-coding-dictionary/afk)
- [Boris Cherny: thread of Jan 2, 2026](https://x.com/bcherny/status/2007179832300581177)
- [Andrew Ng: Using coding agents (letter)](https://charonhub.deeplearning.ai/the-ai-engineering-skills-map-in-detail-using-coding-agents/)
- [Anthropic: Effective harnesses for long-running agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents)
- [Claude Help Center: advanced Claude Code usage tips](https://support.claude.com/en/articles/14554000-advanced-claude-code-usage-tips)
- [Microsoft Learn: assign, track and troubleshoot Copilot coding agent tasks](https://learn.microsoft.com/en-us/training/modules/github-copilot-code-agent/3-assign-track-troubleshoot-copilot-code-agent-tasks)
- [GitHub Docs: Copilot coding agent best practices](https://docs.github.com/copilot/tutorials/coding-agent/best-practices)
- [steipete/agent-scripts: AGENTS.MD](https://github.com/steipete/agent-scripts/blob/main/AGENTS.MD)
- [Boris Cherny, Building Claude Code, 33:41](https://www.youtube.com/watch?v=julbw1JuAz0&t=2021s)
- [Matt Pocock, I Open-Sourced My Own AFK Software Factory, 0:40](https://www.youtube.com/watch?v=E5-QK3CDVQM&t=40s)

---

## S10. Your software factory

Level: Factory

**After this step you can** feed tasks in and get verified PRs out, while the codebase gets better on its own.

### Why it matters

- Lauren Tan: "before you jump into building out a software factory... whenever you correct your agent, try and do it by improving your codebase first. Start with a lint rule to prevent new occurrences of anti-patterns and then clean up those old patterns" (talk, 15:11).
- What her team gets: "last month, our team shipped a ridiculous 11,000 pull requests to production", with reverted PRs "steady at about half a percent" (13:39, 14:21).
- [Matt Pocock](https://raw.githubusercontent.com/mattpocock/skills/main/README.md) keeps the codebase improving: `/retro` after a session and `/improve-codebase-architecture` every few days.
- [Warp Learn](https://www.warp.dev/learn/build-a-self-improving-software-factory/what-is-a-software-factory), a free factory course, adds scoring (agents grade tasks against rubrics you define) and self-improvement (an agent finds tasks that score poorly and suggests changes to the code or agent skills).

### Do this now

**1.** Check the foundations first. Every past correction is a lint rule, type or test (Step 6). The agent proves its work with evidence (Step 6). An independent review runs on every change (Step 8). If any of these is missing, go back before you automate.

**2.** Run the factory loop: a ticket labelled `ready-for-agent` (from `/to-spec`), an agent implements it in a worktree, tests and `/verify` evidence, an independent review, low-risk changes auto-merge, and `/retro` suggests improvements to checks, standards and steering files. Matt Pocock's skills give you the commands:

```text
/ask-matt                          # not sure which skill? ask the router
/grill-with-docs                   # before EVERY change
/to-spec                           # conversation -> spec issue (ready-for-agent)
/to-tickets                        # spec -> tracer-bullet tickets with blockers
/implement <ticket ref>            # tdd + typecheck + tests + commit + code-review
/implement-spec <spec ref>         # whole spec, integration branch, parallel subagents
/improve-codebase-architecture     # every few days
/retro                             # end of session: suggests fixes to checks, standards, tooling
/wayfinder                         # big fuzzy project -> decision map
/handoff                           # before /clear or a new session
```

**3.** Put the agent in CI. Run `/install-github-app` in Claude Code inside your repo. It installs the Claude GitHub App, writes the `@claude` workflow and the PR review workflow, and saves the secret. You must be a repository admin and signed in to the GitHub CLI (`gh auth login`). Then comment `@claude` on an issue or PR. Manual setup: install the app, add the secret and copy `claude.yml` from Ready files.

```text
/install-github-app
```

**4.** Run agents on your issues inside a sandbox with Matt Pocock's Sandcastle (`@ai-hero/sandcastle`, MIT). The default sandbox is Bubblewrap on Linux and WSL2 and Seatbelt on macOS. Its `parallel-planner-with-review` template runs a planner (Opus, one pass) that picks unblocked issues, one implementer per issue (Sonnet, up to 100 passes) in its own sandbox, a reviewer when the branch has new commits, and a merger.

```bash
npm install --save-dev @ai-hero/sandcastle
npx @ai-hero/sandcastle init
cp .sandcastle/.env.example .sandcastle/.env
npx tsx .sandcastle/main.mts
```

**5.** Deploy on merge. Vercel CLI, from its README:

```bash
npm i -g vercel
vercel init     # Pick an example project
cd <PROJECT>    # Change directory to the new project
vercel          # Deploy to the cloud
```

**6.** Make evidence the review. Every PR carries the command output and a screenshot or short video (the evidence prompt from Step 6). Lauren Tan's team reviews "videos, screenshots, diagrams, formal verification" instead of reading every line.

**7.** Cap work in progress when reviews back up. Dex Horthy (Why Software Factories Fail, 17:16): fix the issue description or the program design before you send another wave of agents.

**8.** Keep a task list the agents cannot game. In Anthropic's harness for long-running agents, every feature starts as `"passes": false`, and agents may edit the file "only by changing the status of a passes field". Use the shape in Ready files.

**9.** Add formal verification for your riskiest property. pstack's skill checks invariants that tests cannot reach and leaves a project skill that future agents can rerun:

```text
/create-formal-verification-skill
```

**10.** Add release fuzzing once the basics hold. On every new release, GrokBot automatically spins up a new Cursor project that uses the app like a real user, opens a fix PR for each bug it finds, and auto-merges it (Lauren Tan, 16:21).

**11.** Want a full method with roles and a chief-of-staff agent? BMAD-METHOD v7. It is heavy for a first factory.

```bash
# Interactive installer: pick modules and coding tools once
npx bmad-method

# Or headless for scripts and CI
npx bmad-method install -m method -t claude-code -y
```

### Ready files

**`feature_list.json (one entry)`**. Example entry from Anthropic's Effective harnesses for long-running agents.

```json
{"category": "functional", "description": "New chat button creates a fresh conversation", "steps": ["Navigate to main interface", "Click the 'New Chat' button", "Verify a new conversation is created", "Check that chat area shows welcome state", "Verify conversation appears in sidebar"], "passes": false}
```

**`.github/workflows/claude.yml`**. From anthropics/claude-code-action (examples/claude.yml): the agent answers `@claude` in issues and PRs. Needs the `ANTHROPIC_API_KEY` or `CLAUDE_CODE_OAUTH_TOKEN` secret.

```yaml
name: Claude Code

on:
  issue_comment:
    types: [created]
  pull_request_review_comment:
    types: [created]
  issues:
    types: [opened, assigned]
  pull_request_review:
    types: [submitted]

jobs:
  claude:
    if: |
      (github.event_name == 'issue_comment' && contains(github.event.comment.body, '@claude')) ||
      (github.event_name == 'pull_request_review_comment' && contains(github.event.comment.body, '@claude')) ||
      (github.event_name == 'pull_request_review' && contains(github.event.review.body, '@claude')) ||
      (github.event_name == 'issues' && (contains(github.event.issue.body, '@claude') || contains(github.event.issue.title, '@claude')))
    runs-on: ubuntu-latest
    permissions:
      contents: write
      pull-requests: write
      issues: write
      id-token: write
      actions: read # Required for Claude to read CI results on PRs
    steps:
      - name: Checkout repository
        uses: actions/checkout@v6
        with:
          fetch-depth: 1

      - name: Run Claude Code
        id: claude
        uses: anthropics/claude-code-action@v1
        with:
          anthropic_api_key: ${{ secrets.ANTHROPIC_API_KEY }}

          # Optional: Customize the trigger phrase (default: @claude)
          # trigger_phrase: "/claude"

          # Optional: Trigger when specific user is assigned to an issue
          # assignee_trigger: "claude-bot"

          # Optional: Configure Claude's behavior with CLI arguments
          # claude_args: |
          #   --model claude-opus-4-1-20250805
          #   --max-turns 10
          #   --allowedTools "Bash(npm install),Bash(npm run build),Bash(npm run test:*),Bash(npm run lint:*)"
          #   --system-prompt "Follow our coding standards. Ensure all new code has tests. Use TypeScript for new files."

          # Optional: Advanced settings configuration
          # settings: |
          #   {
          #     "env": {
          #       "NODE_ENV": "test"
          #     }
          #   }
```

**`.sandcastle/main.mts`**. Sandcastle's blank template (Linux, Bubblewrap; macOS imports Seatbelt instead). The task goes in `.sandcastle/prompt.md`.

```ts
import { run, claudeCode } from "@ai-hero/sandcastle";
import { bwrap } from "@ai-hero/sandcastle/sandboxes/bwrap";

// Blank template: customize this to build your own orchestration.
// Run this with: npx tsx .sandcastle/main.mts
// Or add to package.json scripts: "sandcastle": "npx tsx .sandcastle/main.mts"

await run({
  agent: claudeCode("opus"),
  sandbox: bwrap(),
  promptFile: "./.sandcastle/prompt.md",
});
```

### Check yourself

- A ticket labelled `ready-for-agent` became a merged PR with test output and a screenshot or video attached, and you approved it from the artifacts.
- You track reverts. Lauren Tan's team holds them "steady at about half a percent".
- `/retro` suggested at least one new or better check, doc or skill, and you applied it.
- Force-push to shared branches, deploys, data deletion and customer messages still pause for a human.

### Common mistakes

- Automating before the foundations. A loop that produces slop, once automated, produces more slop.
- Auto-merging risky changes. Keep auto-merge for low-risk changes.
- Starting at "Code must not be reviewed by humans." That is the far end of the ladder, not a first factory.
- Never feeding lessons back. No `/retro` and no new checks means the codebase stops getting better.

### Sources

- [Lauren Tan: "All Code Is Slop (Except Mine)", AI Engineer talk (YouTube, 17 min)](https://www.youtube.com/watch?v=O_zcc6Xl12g)
- [mattpocock/skills README](https://raw.githubusercontent.com/mattpocock/skills/main/README.md)
- [mattpocock/skills: to-spec SKILL.md](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/to-spec/SKILL.md)
- [michael-denyer/pstack-claude (unofficial port of pstack)](https://github.com/michael-denyer/pstack-claude)
- [Anthropic: Effective harnesses for long-running agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents)
- [Warp Learn: Build a Self-Improving Software Factory](https://www.warp.dev/learn/build-a-self-improving-software-factory/what-is-a-software-factory)
- [Warp blog: the Warp Learn software factory course](https://www.warp.dev/blog/warp-learn-software-factory-course)
- [Warp: the self-improvement loop](https://www.warp.dev/articles/self-improvement-loop-software-factory)
- [Warp docs: self-improvement](https://docs.warp.dev/factories/measure-and-improve/self-improvement/)
- [StrongDM: Software Factory](https://factory.strongdm.ai/)
- [Simon Willison on the StrongDM software factory](https://simonwillison.net/2026/Feb/7/software-factory/)
- [Stanford Law: Built by agents, tested by agents, trusted by whom?](https://law.stanford.edu/2026/02/08/built-by-agents-tested-by-agents-trusted-by-whom/)
- [bmad-code-org/BMAD-METHOD](https://github.com/bmad-code-org/BMAD-METHOD)
- [anthropics/claude-code-action](https://github.com/anthropics/claude-code-action)
- [Anthropic: Claude Code GitHub Actions](https://code.claude.com/docs/en/github-actions)
- [Matt Pocock: Sandcastle](https://github.com/mattpocock/sandcastle)
- [Vercel CLI README](https://github.com/vercel/vercel/tree/main/packages/cli)
- [Dex Horthy, Why Software Factories Fail, 17:16](https://www.youtube.com/watch?v=Ib5GBkD555M&t=1036s)
- [Matt Pocock, I Open-Sourced My Own AFK Software Factory, 6:53](https://www.youtube.com/watch?v=E5-QK3CDVQM&t=413s)

---

## Sources

### People

- [Andrej Karpathy: post of Jan 26, 2026](https://x.com/karpathy/status/2015883857489522876): Andrej Karpathy: the 20% to 80% shift; the failure modes quoted in the karpathy-skills README.
- [Andrej Karpathy: "agentic engineering" post of Feb 4, 2026](https://x.com/karpathy/status/2019137879310836075): Andrej Karpathy: picks "agentic engineering" as his favorite name.
- [The New Stack: Karpathy names "agentic engineering"](https://thenewstack.io/vibe-coding-is-passe-karpathy-has-a-new-name-for-the-future-of-software/): Andrej Karpathy: from "vibe coding" (Feb 2025) to "agentic engineering" (Feb 2026).
- [Latent Space: notes on Karpathy's Software 3.0 talk](https://www.latent.space/p/s3): Andrej Karpathy: Software 3.0 talk, YC AI Startup School, June 2025 (partial autonomy, autonomy slider).
- [Lauren Tan: "All Code Is Slop (Except Mine)", AI Engineer talk (YouTube, 17 min)](https://www.youtube.com/watch?v=O_zcc6Xl12g): Lauren Tan (GrokBot team): trust first, then automation. Quotes in this course use her timecodes.
- [Lauren Tan, talk at a GrokBot event (video)](https://www.youtube.com/watch?v=Cmoh-yR-usA): Lauren Tan: a longer recording (about 60 min). The timecodes in this course follow the 17-minute AI Engineer talk above.
- [Lauren Tan transcript, Part 1 (secondary)](https://sozai.app/transcript/spacex-ai-engineer-lauren-tan-part-1/): Secondary coverage of Lauren Tan's talk.
- [Lauren Tan talk, video summary (secondary)](https://youtubesummary.com/summary/Cmoh-yR-usA): Secondary coverage of Lauren Tan's talk.
- [Matt Pocock: mattpocock/skills](https://github.com/mattpocock/skills): Matt Pocock: skills for the whole loop, from grilling to retro.
- [Matt Pocock: A Complete Guide To AGENTS.md](https://aihero.dev/a-complete-guide-to-agents-md): Matt Pocock: keep the root context file tiny.
- [Boris Cherny: thread of Jan 2, 2026](https://x.com/bcherny/status/2007179832300581177): Boris Cherny, creator of Claude Code: plan mode, parallel sessions, pre-allowed commands.
- [Simon Willison: Vibe engineering](https://simonwillison.net/2025/Oct/7/vibe-engineering/): Simon Willison: tests as the multiplier; what stays the human's job.
- [Simon Willison: Agentic Engineering Patterns](https://simonwillison.net/guides/agentic-engineering-patterns/what-is-agentic-engineering/): Simon Willison: Agentic Engineering Patterns guide.
- [Kent Beck: Augmented Coding: Beyond the Vibes](https://tidyfirst.substack.com/p/augmented-coding-beyond-the-vibes): Kent Beck: augmented coding, TDD and Tidy First with agents.
- [Geoffrey Huntley: Ralph](https://ghuntley.com/ralph/): Geoffrey Huntley: the Ralph loop.
- [Harper Reed: My LLM codegen workflow atm](https://harper.blog/2025/02/16/my-llm-codegen-workflow-atm/): Harper Reed: idea, spec, plan, then execution, with spec.md, prompt_plan.md and todo.md.
- [Addy Osmani: My LLM coding workflow going into 2026](https://addyosmani.com/blog/ai-coding-workflow/): Addy Osmani: spec first, small iterative chunks.
- [Simon Willison on Dan Shapiro's five levels](https://simonwillison.net/2026/Jan/28/the-five-levels/): Dan Shapiro: the five levels, from spicy autocomplete to the dark factory.
- [StrongDM: Software Factory](https://factory.strongdm.ai/): StrongDM: the software factory manifesto.
- [Andrew Ng: The AI Engineering Skills Map](https://www.deeplearning.ai/the-batch/the-ai-engineering-skills-map): Andrew Ng: using coding agents as one of four core AI engineering skills for 2026.
- [Andrew Ng: The Benefits of Lazy Prompting](https://www.deeplearning.ai/the-batch/the-benefits-of-lazy-prompting): Andrew Ng: send a quick prompt or the raw error first.
- [HumanLayer: Advanced context engineering for coding agents (Dex Horthy)](https://github.com/humanlayer/advanced-context-engineering-for-coding-agents/blob/main/ace-fca.md): Dex Horthy: frequent intentional compaction, research, plan, implement.
- [steipete/agent-scripts: AGENTS.MD](https://github.com/steipete/agent-scripts/blob/main/AGENTS.MD): Peter Steinberger: his shared agent rules.

### Free courses and guides

- [Anthropic Academy: Claude Code in Action](https://anthropic.skilljar.com/claude-code-in-action): Anthropic Academy, free with email signup: CLAUDE.md, skills, permission modes, hooks, verification, headless runs.
- [DeepLearning.AI: Vibe Coding 101 with Replit](https://www.deeplearning.ai/short-courses/vibe-coding-101-with-replit/): Beginner short course: principles of agentic code development.
- [DeepLearning.AI: Build Apps with Windsurf's AI Coding Agents](https://www.deeplearning.ai/short-courses/build-apps-with-windsurfs-ai-coding-agents): Beginner short course: building apps with an IDE coding agent.
- [Google codelab: Getting Started with Google Antigravity](https://codelabs.developers.google.com/getting-started-google-antigravity): Install and configure Antigravity; rules, workflows and artifacts.
- [Google codelab: Getting Started with Antigravity IDE](https://codelabs.developers.google.com/getting-started-agy-ide): A newer IDE-focused Antigravity intro.
- [Google codelab: Authoring Google Antigravity Skills](https://codelabs.developers.google.com/getting-started-with-antigravity-skills): Writing skills for Antigravity's agent.
- [Warp Learn: Build a Self-Improving Software Factory](https://www.warp.dev/learn/build-a-self-improving-software-factory/what-is-a-software-factory): A free software factory course: agents, automations, runners, skills, scorers.
- [freeCodeCamp: Claude Code Handbook](https://www.freecodecamp.org/news/claude-code-handbook/): A long beginner handbook on Claude Code.
- [Microsoft Learn: assign, track and troubleshoot Copilot coding agent tasks](https://learn.microsoft.com/en-us/training/modules/github-copilot-code-agent/3-assign-track-troubleshoot-copilot-code-agent-tasks): How to assign, track and troubleshoot Copilot coding agent tasks.
- [Matt Pocock: progressive disclosure (AI coding dictionary)](https://www.aihero.dev/ai-coding-dictionary/progressive-disclosure): Matt Pocock's AI coding dictionary: progressive disclosure.
- [Matt Pocock: AFK (AI coding dictionary)](https://www.aihero.dev/ai-coding-dictionary/afk): Matt Pocock's AI coding dictionary: AFK.
- [Talk: Ralph loops, AI Engineer Europe 2026](https://ai.engineer/talks/2TLXsxkz0zI-ralph-loops-build-dumb-ai-loops-that): Talk on Ralph loops.

### Official docs and posts

- [Anthropic: Best practices for Claude Code](https://code.claude.com/docs/en/best-practices): The most quoted page in this course.
- [Anthropic: Effective harnesses for long-running agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents): Initializer and coding agents, feature lists, one feature at a time.
- [Claude Code docs index](https://code.claude.com/docs/llms.txt): Index of all Claude Code docs pages.
- [Claude Help Center: advanced Claude Code usage tips](https://support.claude.com/en/articles/14554000-advanced-claude-code-usage-tips): Worktrees for parallel agents and other tips.
- [OpenAI: Codex best practices](https://developers.openai.com/codex/learn/best-practices): Plan mode, AGENTS.md, /init, PLANS.md, skills, code_review.md.
- [AGENTS.md open format](https://agents.md/): The open AGENTS.md format.
- [GitHub Docs: Copilot cloud agent, get the best results](https://docs.github.com/en/copilot/tutorials/cloud-agent/get-the-best-results): Copilot instruction files and how its cloud agent reads them.
- [GitHub Docs: Copilot coding agent best practices](https://docs.github.com/copilot/tutorials/coding-agent/best-practices): Well-scoped issues with acceptance criteria.
- [GitHub Blog: 5 tips for writing better custom instructions for Copilot](https://github.blog/developer-skills/github/5-tips-for-writing-better-custom-instructions-for-copilot/): Short, self-contained instructions.
- [Warp: the self-improvement loop](https://www.warp.dev/articles/self-improvement-loop-software-factory): Scorers and observer agents.
- [Simon Willison on the StrongDM software factory](https://simonwillison.net/2026/Feb/7/software-factory/): Commentary on the StrongDM manifesto.
- [Stanford Law: Built by agents, tested by agents, trusted by whom?](https://law.stanford.edu/2026/02/08/built-by-agents-tested-by-agents-trusted-by-whom/): Commentary on agent-built, agent-tested code.
- [Anthropic: Hooks guide](https://code.claude.com/docs/en/hooks-guide): Protect-files, format-on-edit and Stop hook examples.

### Repos

- [anthropics/claude-code (install)](https://github.com/anthropics/claude-code): Claude Code itself.
- [forrestchang/andrej-karpathy-skills](https://github.com/forrestchang/andrej-karpathy-skills): Four rules as CLAUDE.md or a plugin. A community distillation, not an official release.
- [Matt Pocock: mattpocock/skills](https://github.com/mattpocock/skills): grill-me, to-spec, to-tickets, tdd, implement, code-review, handoff, wayfinder.
- [michael-denyer/pstack-claude (unofficial port of pstack)](https://github.com/michael-denyer/pstack-claude): Unofficial port of Lauren Tan's pstack for Claude Code, Codex, Copilot and more.
- [obra/superpowers](https://github.com/obra/superpowers): Skills that trigger on their own: brainstorming, plans, TDD, debugging, review.
- [github/spec-kit](https://github.com/github/spec-kit): Spec-driven development: constitution, specify, plan, tasks, implement.
- [microsoft/playwright-mcp](https://github.com/microsoft/playwright-mcp): Lets the agent drive a real browser.
- [upstash/context7](https://github.com/upstash/context7): Current library docs for the agent.
- [anthropics/skills](https://github.com/anthropics/skills): Anthropic's official skills.
- [agentsmd/agents.md](https://github.com/agentsmd/agents.md): The AGENTS.md format.
- [ryoppippi/ccusage](https://github.com/ryoppippi/ccusage): Token and cost reports for Claude Code, Codex and others.
- [0xquinto/bcherny-claude (community recreation of Boris Cherny's setup)](https://github.com/0xquinto/bcherny-claude): Community recreation of Boris Cherny's setup.
- [Clayton Farr: The Ralph Playbook](https://github.com/ClaytonFarr/ralph-playbook): Geoffrey Huntley's Ralph playbook.
- [Kent Beck: CLAUDE.md in KentBeck/BPlusTree3](https://raw.githubusercontent.com/KentBeck/BPlusTree3/main/rust/docs/CLAUDE.md): Kent Beck's TDD CLAUDE.md.
- [davila7/claude-code-templates](https://github.com/davila7/claude-code-templates): A catalog CLI of skills, agents, commands, MCPs, hooks.
- [hesreallyhim/awesome-claude-code](https://github.com/hesreallyhim/awesome-claude-code): A curated index; see Start Here and Security.
- [wshobson/agents](https://github.com/wshobson/agents): Many small plugins; install only what you need.
- [affaan-m/everything-claude-code (ECC)](https://github.com/affaan-m/everything-claude-code): A large harness of agents, skills, hooks and commands. Heavy for beginners.
- [bmad-code-org/BMAD-METHOD](https://github.com/bmad-code-org/BMAD-METHOD): A full agile method with roles. Heavy for beginners.
- [Ralph loop plugin page (commands not checked)](https://claude.com/plugins/ralph-loop): Official Ralph loop plugin page; commands not checked.
- [cursor/plugins: pstack (Lauren Tan's upstream)](https://github.com/cursor/plugins/tree/main/pstack): Lauren Tan's pstack, official install.
- [Matt Pocock: Sandcastle](https://github.com/mattpocock/sandcastle): Agents in a sandbox: planner, implementers, reviewer, merger.
- [anthropics/claude-code-action](https://github.com/anthropics/claude-code-action): Claude Code in GitHub Actions: @claude workflow and PR review.
- [openai/codex-action](https://github.com/openai/codex-action): Codex in GitHub Actions: PR review bot.
