#!/usr/bin/env bash
# Fails (exit 1) if a skill required by AGENTS.md / TODO.md §A is not installed in this repo.
# Looks in .agents/skills and .claude/skills (the two locations the skills CLI installs to).
# NOTE: this only checks that skills are INSTALLED. A green run does not mean the repo has a lint/test/CI gate
# (it doesn't yet - see AGENTS.md "State of the repo" and TODO.md NEW-103).
# Wire into CI / a pre-session hook so "agents must follow these skills" is checked, not just written down.
set -u
required=(
  coding-standards frontend-patterns react-patterns react-performance react-testing vite-patterns
  frontend-design-direction frontend-design dotnet-patterns csharp-testing mysql-patterns
  agent-architecture-audit security-review
)
root="$(cd "$(dirname "$0")/.." && pwd)"
missing=()
for s in "${required[@]}"; do
  if [ -f "$root/.agents/skills/$s/SKILL.md" ] || [ -f "$root/.claude/skills/$s/SKILL.md" ]; then
    echo "ok       $s"
  else
    echo "MISSING  $s"; missing+=("$s")
  fi
done
if [ "${#missing[@]}" -gt 0 ]; then
  echo
  echo "${#missing[@]} required skill(s) missing. Install with:  npx -y skills add affaan-m/ecc --skill <name> -y"
  echo "frontend-design comes from another repo:  npx -y skills add affaan-m/everything-claude-code --skill frontend-design -y"
  exit 1
fi
echo "All ${#required[@]} required skills installed."
