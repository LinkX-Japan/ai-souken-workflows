## Agent Skillのユースケース

### コミットメッセージの自動生成

最もシンプルな構成で、**SKILL.md 1つのみで完結**するスキルです。
````
---
name: commit-helper
description: >
  Generate clear commit messages from staged changes.
  Use when the user asks to write a commit message,
  review staged changes, or prepare a commit.
---

# Commit Message Generator

## Instructions

1. Run `git diff --staged` to see what has changed
2. Identify which files were modified and what the changes do
3. Write a commit message with:
   - A summary line under 50 characters (present tense)
   - A blank line
   - A detailed description explaining what and why
4. List the affected components

## Rules

- Use present tense ("Add feature" not "Added feature")
- Explain what and why, not how
- If changes span multiple concerns, suggest splitting into separate commits

## Example output
```
feat: add rate limiting to login endpoint

Add token bucket rate limiter to /api/login to prevent
brute force attacks. Limits to 5 attempts per minute
per IP address.

Affected: src/middleware/auth.ts, src/config/limits.ts
```
```
````

このスキルがない場合、コミットメッセージの書き方は毎回バラバラになってしまいます。スキルを作成することで**同じルールで統一**されます。

### コードレビューの定型化

コードのレビューを**定型化・標準化**するスキルです。

````
---
name: code-reviewer
description: >
  Review code for best practices and potential issues.
  Use when reviewing code, checking PRs,
  or analyzing code quality.
allowed-tools: Read, Grep, Glob
---

# Code Reviewer

## Review Checklist

Every review must cover these 5 points in order:

1. **Code organization** — Is the structure logical? Are responsibilities clearly separated?
2. **Error handling** — Are errors caught and handled appropriately?
3. **Performance** — Are there unnecessary loops, redundant queries, or memory issues?
4. **Security** — Is user input validated? Are there injection risks?
5. **Test coverage** — Are the changes covered by tests?

## Output Format

For each point, report one of:
- ✅ Good — no issues found
- ⚠️ Warning — potential concern (explain)
- ❌ Problem — should be fixed before merge (explain)

## Instructions

1. Use Read to open the target files
2. Use Grep to search for common anti-patterns
3. Use Glob to find related files (tests, configs)
4. Go through the checklist and report findings

## What NOT to do

- Do NOT modify any files
- Do NOT suggest auto-fixes — only report findings
- Do NOT run any commands — this is a read-only review
```
````

このスキルを使うことで**レビューの観点を統一**できます。さらに、`allowed-tools: Read, Grep, Glob` でファイルの書き換えを禁止しているので、**誤ってコードを変更するリスクがなくなります**。

このように普段Claudeに頼んでいることに制限をつけたり、形式を指定したりすることで**ミスを減らし、作業を簡略化**できます。

![コードレビュー実行結果](https://github.com/LinkX-Japan/ai-souken-workflows/blob/main/claudecode/guides/claude-code/images/agent-skill/code-review.png)
