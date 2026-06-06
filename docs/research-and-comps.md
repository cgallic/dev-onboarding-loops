# Research And Comps

This project sits between developer onboarding, AI coding-agent practice, and local knowledge systems.

The practical wedge is narrow:

> Make the repo easier to enter every time onboarding fails.

## Public Signals

### Anthropic Claude Code

Anthropic's Claude Code guidance strongly supports repo-native agent memory. Their best-practices guidance recommends maintaining `CLAUDE.md` as a concise, reviewed project file with commands, workflow rules, and project-specific conventions. It also says Claude Code can be used as an onboarding workflow for asking senior-engineer-style codebase questions and reducing load on other engineers.

Source: [Anthropic Claude Code best practices](https://www.anthropic.com/engineering/claude-code-best-practices)

Implication for this project:

- `AGENTS.md` and similar files should be treated like code.
- Agent instructions should be concise, reviewed, and tested against behavior.
- Repo-native setup and verification commands matter more than generic AI chat advice.
- Onboarding should use agents for exploration, but still close the loop by patching repo artifacts.

### Anthropic Team Usage

Anthropic's team usage writeup emphasizes human workflows around Claude Code, not just model capability. The useful pattern is pairing agentic coding with design docs, tests, periodic human review, and concrete workflow changes.

Source: [How Anthropic teams use Claude Code](https://www.anthropic.com/news/how-anthropic-teams-use-claude-code)

Implication:

- The product should not be "AI reads everything and scores people."
- The product should be "AI and humans make local engineering workflows more repeatable."
- First tickets, handoffs, and review loops are the right unit of improvement.

### GitHub Copilot Custom Instructions

GitHub supports repository-level Copilot instructions through `.github/copilot-instructions.md`, and Copilot agent skills through `SKILL.md` folders with optional scripts and resources.

Sources:

- [GitHub Copilot repository custom instructions](https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot)
- [GitHub Copilot agent skills](https://docs.github.com/en/copilot/how-tos/use-copilot-agents/coding-agent/create-skills)

Implication:

- Multiple agent ecosystems are converging on repo-local instruction files.
- Dev Onboarding Loops should stay tool-agnostic: `AGENTS.md`, `CLAUDE.md`, `.github/copilot-instructions.md`, and skills can all consume the same underlying onboarding memory.
- Scripts and resources should live near instructions, not in a private dashboard.

### OSS Newcomer Research

Recent OSS research continues to focus on good-first issues, newcomer PRs, and onboarding recommendations. The pattern is consistent: newcomers need scoped, real work with clear acceptance criteria and maintainer feedback.

Sources:

- [A Longitudinal Analysis of Good First Issue Practices and Newcomer Pull Requests in Popular OSS Projects](https://arxiv.org/abs/2604.27532)
- [From First Patch to Long-Term Contributor: Evaluating Onboarding Recommendations for OSS Newcomers](https://arxiv.org/abs/2407.04159)

Implication:

- A first-ticket ladder is not decorative. It is the bridge between setup and contribution.
- The first ticket should be real, scoped, verified, and safe.
- Good onboarding should optimize for first useful contribution, not just first successful install.

### Multi-Agent Onboarding Assistants

Research prototypes such as "Onboarding Buddy" explore LLM, RAG, and multi-agent approaches to onboarding assistance.

Source: [A Multi-agent Onboarding Assistant based on Large Language Models, Retrieval Augmented Generation, and Chain-of-Thought](https://arxiv.org/abs/2503.23421)

Implication:

- Retrieval and agents can help, but their outputs need governance.
- Repo artifacts should distinguish evidence, decisions, and instructions.
- Agent-written onboarding memory should not become policy without review.

## Competitive Categories

### Transcript Analytics

Products in this category analyze coding sessions, prompts, chats, or recordings after work happens.

Strengths:

- Can surface repeated questions.
- Can reveal hidden workflows.
- Can summarize how AI tools are used.

Weaknesses:

- Often starts with private data extraction.
- Can drift into surveillance.
- Insights still need manual conversion into repo changes.
- Does not inherently prove setup works.

Dev Onboarding Loops position:

- Use transcripts only as optional evidence.
- Default to local checks, explicit handoffs, and repo patches.
- Measure repaired friction, not private conversation volume.

### Internal Developer Portals

Portals can centralize docs, service catalogs, ownership, runbooks, and environment links.

Strengths:

- Good for multi-service organizations.
- Useful for ownership and discovery.
- Can standardize onboarding surfaces.

Weaknesses:

- Heavy to adopt.
- Often drifts away from the repo.
- May not catch local setup failures.

Dev Onboarding Loops position:

- Start repo-local.
- Let portals index the artifacts later.
- Keep setup truth near the code.

### AI Coding Agent Instructions

Tools like Claude Code and GitHub Copilot increasingly support repo-level instructions and skills.

Strengths:

- Improves agent behavior immediately.
- Lives close to code.
- Can encode verification and workflow rules.

Weaknesses:

- Easy to bloat.
- Can diverge from human docs.
- Does not automatically capture onboarding friction.

Dev Onboarding Loops position:

- Treat agent instructions as one artifact in a broader onboarding loop.
- Keep human and agent docs aligned.
- Add doctor checks and friction logs so instructions get tested.

### Environment Automation

Codespaces, dev containers, Nix, Docker Compose, and similar tools reduce setup variance.

Strengths:

- Fast path to a running environment.
- Great for homogeneous stacks.
- Reduces machine-specific drift.

Weaknesses:

- Still needs workflow docs, first tickets, and ownership.
- Does not explain architecture.
- Can hide complexity until the first real change.

Dev Onboarding Loops position:

- Complement environment automation.
- Doctor should detect whether the expected environment path exists.
- First tickets should prove the environment supports real work.

## Product Principles From The Landscape

1. Keep onboarding memory repo-native.
2. Make setup claims checkable.
3. Treat first useful contribution as the core metric.
4. Separate evidence from reviewed instructions.
5. Keep agent instructions concise and tested.
6. Patch docs and scripts from friction before building dashboards.
7. Make private transcript ingestion optional, never default.

## The Opening

The market has tools for AI coding, tools for docs, tools for internal portals, and tools for analytics. The missing primitive is a small local loop that says:

```text
This repo claimed setup would work.
It did not.
Here is the artifact we patched so the next person starts ahead.
```

That is the lane.
